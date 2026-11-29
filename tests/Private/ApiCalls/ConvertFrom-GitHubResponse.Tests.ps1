<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: ConvertFrom-GitHubResponse.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the ConvertFrom-GitHubResponse, Get-GitHubLinkHeader & New-GitHubErrorRecord private functions

.PARAMETER ModuleName
    The name of the local module to import

.PARAMETER Version
    The version of the local module to import

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.LINK
    https://celerium.org
#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.GitHub',

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory = $true)]
    [ValidateSet('built', 'notBuilt')]
    [string]$BuildTarget
)

BeforeAll {
    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget
}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name

    $TextCases = @(
        @{ ContentType = 'text/plain; charset=utf-8' }
        @{ ContentType = 'text/html' }
        @{ ContentType = 'application/vnd.github.diff; charset=utf-8' }
        @{ ContentType = 'application/vnd.github.v3.patch' }
        @{ ContentType = 'application/vnd.github.sha' }
        @{ ContentType = 'application/vnd.github.raw+json' }
    )

    $JsonCases = @(
        @{ ContentType = 'application/json; charset=utf-8' }
        @{ ContentType = 'application/vnd.github+json' }
        @{ ContentType = 'application/vnd.github.html+json' }
        @{ ContentType = 'application/problem+json' }
    )

    $ErrorCases = @(
        @{ Code = 400; Category = 'NotSpecified' }
        @{ Code = 401; Category = 'AuthenticationError' }
        @{ Code = 403; Category = 'PermissionDenied' }
        @{ Code = 404; Category = 'ObjectNotFound' }
        @{ Code = 409; Category = 'ResourceExists' }
        @{ Code = 422; Category = 'InvalidData' }
        @{ Code = 429; Category = 'LimitsExceeded' }
        @{ Code = 500; Category = 'ConnectionError' }
        @{ Code = 502; Category = 'ConnectionError' }
        @{ Code = 503; Category = 'ConnectionError' }
    )
}

Describe "Testing the response, link header & error record functions with [ $PesterTestName ]" -Tag @('ApiCalls') {

    Context "[ ConvertFrom-GitHubResponse ] testing function" {

        It "Parses a JSON object (<ContentType>)" -ForEach $JsonCases {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ ContentType = $ContentType } -ScriptBlock {
                ConvertFrom-GitHubResponse -Content ([System.Text.Encoding]::UTF8.GetBytes('{"id":1,"name":"x","nested":{"a":[1,2]}}')) -ContentType $ContentType
            }
            $Result.id | Should -Be 1
            $Result.name | Should -Be 'x'
            @($Result.nested.a).Count | Should -Be 2
        }

        It "Returns a JSON array as one array object" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                $Parsed = ConvertFrom-GitHubResponse -Content ([System.Text.Encoding]::UTF8.GetBytes('[{"a":1},{"a":2},{"a":3}]')) -ContentType 'application/json'
                @{ IsArray = ($Parsed -is [array]); Count = @($Parsed).Count; Second = $Parsed[1].a }
            }
            $Result.IsArray | Should -BeTrue
            $Result.Count | Should -Be 3
            $Result.Second | Should -Be 2
        }

        It "Keeps a one item JSON array as an array" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                $Parsed = ConvertFrom-GitHubResponse -Content ([System.Text.Encoding]::UTF8.GetBytes('[{"a":1}]')) -ContentType 'application/json'
                @{ IsArray = ($Parsed -is [array]); Count = @($Parsed).Count }
            }
            $Result.IsArray | Should -BeTrue
            $Result.Count | Should -Be 1
        }

        It "Returns an empty array object for an empty JSON array" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                $Parsed = ConvertFrom-GitHubResponse -Content ([System.Text.Encoding]::UTF8.GetBytes('[]')) -ContentType 'application/json'
                @{ IsNull = ($null -eq $Parsed); IsArray = ($Parsed -is [array]); Count = @($Parsed).Count }
            }
            $Result.IsNull | Should -BeFalse
            $Result.IsArray | Should -BeTrue
            $Result.Count | Should -Be 0
        }

        It "Keeps JSON dates as strings" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                ConvertFrom-GitHubResponse -Content ([System.Text.Encoding]::UTF8.GetBytes('{"created_at":"2025-01-02T03:04:05Z"}')) -ContentType 'application/json'
            }
            $Result.created_at | Should -BeOfType [string]
            $Result.created_at | Should -BeExactly '2025-01-02T03:04:05Z'
        }

        It "Parses JSON documents larger than 2 MB" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                $Json = '[' + ((1..25000 | ForEach-Object { '{"id":' + $_ + ',"name":"' + ('x' * 90) + '"}' }) -join ',') + ']'
                $Parsed = ConvertFrom-GitHubResponse -Content ([System.Text.Encoding]::UTF8.GetBytes($Json)) -ContentType 'application/json'
                @{ Length = $Json.Length; Count = @($Parsed).Count; Last = $Parsed[-1].id; IsPSObject = ($Parsed[0] -is [System.Management.Automation.PSCustomObject]) }
            }
            $Result.Length | Should -BeGreaterThan 2000000
            $Result.Count | Should -Be 25000
            $Result.Last | Should -Be 25000
            $Result.IsPSObject | Should -BeTrue
        }

        It "Ignores a UTF-8 byte order mark" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                $Bytes = [byte[]](0xEF, 0xBB, 0xBF) + [System.Text.Encoding]::UTF8.GetBytes('{"a":1}')
                ConvertFrom-GitHubResponse -Content $Bytes -ContentType 'application/json'
            }
            $Result.a | Should -Be 1
        }

        It "Returns text as a UTF-8 string (<ContentType>)" -ForEach $TextCases {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ ContentType = $ContentType } -ScriptBlock {
                ConvertFrom-GitHubResponse -Content ([System.Text.Encoding]::UTF8.GetBytes("diff --git a/x b/x`n+caf$([char]0x00E9)")) -ContentType $ContentType
            }
            $Result | Should -BeOfType [string]
            $Result | Should -Match 'diff --git'
            $Result | Should -Match ([string][char]0x00E9)
        }

        It "Returns bytes for binary content without unrolling them" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                $Parsed = ConvertFrom-GitHubResponse -Content ([byte[]](0, 1, 2, 255)) -ContentType 'application/octet-stream'
                @{ IsBytes = ($Parsed -is [byte[]]); Length = $Parsed.Length; Last = $Parsed[3] }
            }
            $Result.IsBytes | Should -BeTrue
            $Result.Length | Should -Be 4
            $Result.Last | Should -Be 255
        }

        It "Returns bytes for an unknown content type" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                $Parsed = ConvertFrom-GitHubResponse -Content ([byte[]](1, 2)) -ContentType 'application/zip'
                $Parsed -is [byte[]]
            }
            $Result | Should -BeTrue
        }

        It "Returns nothing for an empty body" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                $A = ConvertFrom-GitHubResponse -Content ([byte[]]@()) -ContentType 'application/json'
                $B = ConvertFrom-GitHubResponse -Content $null -ContentType 'application/json'
                @{ A = ($null -eq $A); B = ($null -eq $B) }
            }
            $Result.A | Should -BeTrue
            $Result.B | Should -BeTrue
        }

    }

    Context "[ Get-GitHubLinkHeader ] testing function" {

        It "Parses next, prev, first & last" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                Get-GitHubLinkHeader -Link '<https://api.github.com/x?page=2>; rel="next", <https://api.github.com/x?page=9>; rel="last", <https://api.github.com/x?page=1>; rel="first", <https://api.github.com/x?page=1>; rel="prev"'
            }
            $Result['next'] | Should -Be 'https://api.github.com/x?page=2'
            $Result['last'] | Should -Be 'https://api.github.com/x?page=9'
            $Result['first'] | Should -Be 'https://api.github.com/x?page=1'
            $Result['prev'] | Should -Be 'https://api.github.com/x?page=1'
        }

        It "Keeps commas inside urls" {
            $Result = InModuleScope -ModuleName $ModuleName -ScriptBlock {
                Get-GitHubLinkHeader -Link '<https://api.github.com/x?labels=a,b&page=2>; rel="next"'
            }
            $Result['next'] | Should -Be 'https://api.github.com/x?labels=a,b&page=2'
        }

        It "Returns an empty hashtable for null, empty or no link" -ForEach @(@{ Link = $null }, @{ Link = '' }, @{ Link = 'garbage' }) {
            $Result = InModuleScope -ModuleName $ModuleName -Parameters @{ Link = $Link } -ScriptBlock { Get-GitHubLinkHeader -Link $Link }
            $Result.Count | Should -Be 0
        }

    }

    Context "[ New-GitHubErrorRecord ] testing function" {

        It "Maps a [ <Code> ] response to the category [ <Category> ] & error id" -ForEach $ErrorCases {
            $Record = InModuleScope -ModuleName $ModuleName -Parameters @{ Response = (New-TestHttpResponse -StatusCode $Code -Body @{ message = 'Oops' }) } -ScriptBlock {
                New-GitHubErrorRecord -Response $Response -Method GET -Uri 'https://api.github.com/repos/o/r'
            }
            $Record | Should -BeOfType [System.Management.Automation.ErrorRecord]
            $Record.CategoryInfo.Category | Should -Be $Category
            $Record.FullyQualifiedErrorId | Should -Be "GitHubApi.$Code"
        }

        It "Formats the message with code, reason, method, path, message & documentation url" {
            $Response = New-TestHttpResponse -StatusCode 404 -Body @{ message = 'Not Found'; documentation_url = 'https://docs.github.com/rest/repos/repos#get-a-repository' } -Headers @{ 'x-github-request-id' = 'ABCD:1234' }
            $Record = InModuleScope -ModuleName $ModuleName -Parameters @{ Response = $Response } -ScriptBlock {
                New-GitHubErrorRecord -Response $Response -Method GET -Uri 'https://api.github.com/repos/o/r?per_page=1'
            }
            $Record.Exception.Message | Should -Be 'GitHub API [404 Not Found] GET /repos/o/r: Not Found (https://docs.github.com/rest/repos/repos#get-a-repository)'
        }

        It "Fills the TargetObject" {
            $Response = New-TestHttpResponse -StatusCode 404 -Body @{ message = 'Not Found'; documentation_url = 'https://docs.github.com/x' } -Headers @{ 'x-github-request-id' = 'ABCD:1234' }
            $Record = InModuleScope -ModuleName $ModuleName -Parameters @{ Response = $Response } -ScriptBlock {
                New-GitHubErrorRecord -Response $Response -Method DELETE -Uri 'https://api.github.com/repos/o/r'
            }
            $Target = $Record.TargetObject
            $Target.StatusCode          | Should -Be 404
            $Target.Method              | Should -Be 'DELETE'
            $Target.Uri                 | Should -Be 'https://api.github.com/repos/o/r'
            $Target.Message             | Should -Be 'Not Found'
            $Target.DocumentationUrl    | Should -Be 'https://docs.github.com/x'
            $Target.RequestId           | Should -Be 'ABCD:1234'
            $Target.PSObject.Properties.Name | Should -Contain 'Errors'
        }

        It "Adds the errors[] details to the message & TargetObject" {
            $Response = New-TestHttpResponse -StatusCode 422 -Body @{
                message = 'Validation Failed'
                errors  = @(@{ resource = 'Issue'; field = 'title'; code = 'missing_field' }, @{ resource = 'Issue'; code = 'custom'; message = 'Too long' })
            }
            $Record = InModuleScope -ModuleName $ModuleName -Parameters @{ Response = $Response } -ScriptBlock {
                New-GitHubErrorRecord -Response $Response -Method POST -Uri 'https://api.github.com/repos/o/r/issues'
            }
            $Record.Exception.Message | Should -Match 'Validation Failed'
            $Record.Exception.Message | Should -Match 'resource=Issue field=title code=missing_field'
            $Record.Exception.Message | Should -Match 'code=custom message=Too long'
            @($Record.TargetObject.Errors).Count | Should -Be 2
        }

        It "Uses the body text when the response is not JSON" {
            $Response = New-TestHttpResponse -StatusCode 502 -Body 'Bad gateway from proxy' -ContentType 'text/plain'
            $Record = InModuleScope -ModuleName $ModuleName -Parameters @{ Response = $Response } -ScriptBlock {
                New-GitHubErrorRecord -Response $Response -Method GET -Uri 'https://api.github.com/zen'
            }
            $Record.Exception.Message | Should -Be 'GitHub API [502 Bad Gateway] GET /zen: Bad gateway from proxy'
        }

        It "Handles an empty body" {
            $Response = New-TestHttpResponse -StatusCode 500
            $Record = InModuleScope -ModuleName $ModuleName -Parameters @{ Response = $Response } -ScriptBlock {
                New-GitHubErrorRecord -Response $Response -Method GET -Uri 'https://api.github.com/zen'
            }
            $Record.Exception.Message | Should -Match '^GitHub API \[500 Internal Server Error\] GET /zen'
        }

        It "Supports a category override & additional text" {
            $Response = New-TestHttpResponse -StatusCode 403 -Body @{ message = 'rate limit' }
            $Record = InModuleScope -ModuleName $ModuleName -Parameters @{ Response = $Response } -ScriptBlock {
                New-GitHubErrorRecord -Response $Response -Method GET -Uri 'https://api.github.com/zen' -Category LimitsExceeded -AdditionalMessage 'Resets later' -OperationId 'meta/zen'
            }
            $Record.CategoryInfo.Category | Should -Be 'LimitsExceeded'
            $Record.Exception.Message | Should -Match 'Resets later'
            $Record.Exception.Message | Should -Match '\[meta/zen\]'
        }

    }

}
