<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: PublicFunctions.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for every generated public function

.DESCRIPTION
    Verifies that every operation of the GitHub OpenAPI description has exactly one generated function (endpoint
    coverage), that the function & alias names follow the naming rules, that every function builds the expected
    request (method, path, query, body), that write functions support -WhatIf, & that every function has complete
    comment based help

    Send-GitHubHttpRequest is mocked in every test, so no real API calls are ever made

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

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory=$true)]
    [ValidateSet('built','notBuilt')]
    [string]$BuildTarget
)

BeforeDiscovery {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    $PesterTestName = (Get-Item -Path $PSCommandPath).Name

    # One test per category keeps the output readable & the run fast
    $CategoryData = @(Get-TestEndpointData | ForEach-Object { $_.Implemented } | Group-Object -Property { $_.Category } | Sort-Object -Property Name | ForEach-Object { @{ Category = $_.Name } })

}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget


    $EndpointData   = Get-TestEndpointData
    $Implemented    = @($EndpointData.Implemented)
    $Module         = Get-Module -Name $ModuleName
    $Commands       = @{}
    foreach ($Command in (Get-Command -Module $ModuleName -CommandType Function)) { $Commands[$Command.Name] = $Command }
    $CommonNames    = [System.Management.Automation.PSCmdlet]::CommonParameters + [System.Management.Automation.PSCmdlet]::OptionalCommonParameters + @('WhatIf', 'Confirm')

    $ByOperation    = @{}
    foreach ($Endpoint in $Implemented) { $ByOperation[$Endpoint.OperationId] = $Endpoint.FunctionName }

    $TempFile = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath "Celerium.GitHub.Test.$([guid]::NewGuid().ToString('N')).bin"
    [System.IO.File]::WriteAllBytes($TempFile, [byte[]](1, 2, 3, 4, 5))

    function Get-TestOperationFunction {
        param ([string]$OperationId)
        if (-not $ByOperation.ContainsKey($OperationId)) { throw "No function is tracked for the operation [ $OperationId ]" }
        return $ByOperation[$OperationId]
    }

    function Get-TestCallParameter {
        # Values for the parameters that are mandatory in the default parameter set (switches included)
        param ([System.Management.Automation.CommandInfo]$Command, [string]$ParameterSetName)

        $Values     = Get-TestParameterSet -Command $Command -ParameterSetName $ParameterSetName
        $SetInfo    = if ($ParameterSetName) { $Command.ParameterSets | Where-Object { $_.Name -eq $ParameterSetName } | Select-Object -First 1 }
                      elseif ($Command.DefaultParameterSet) { $Command.ParameterSets | Where-Object { $_.Name -eq $Command.DefaultParameterSet } | Select-Object -First 1 }
                      else { $Command.ParameterSets | Select-Object -First 1 }

        foreach ($Parameter in $SetInfo.Parameters) {
            if ($Parameter.ParameterType -eq [switch] -and $Parameter.IsMandatory -and $Parameter.Name -notin $CommonNames) { $Values[$Parameter.Name] = [System.Management.Automation.SwitchParameter]::Present }
        }
        if ($Values.ContainsKey('InFile')) { $Values['InFile'] = $TempFile }
        return $Values
    }

    function Invoke-TestFunction {
        # Calls a generated function once with a queued response & returns the recorded requests plus the output
        param (
            [string]$FunctionName,
            [hashtable]$Parameters,
            [object[]]$Response = @((New-TestHttpResponse -StatusCode 200 -Body '{}'))
        )

        Set-TestHttpQueue -ModuleName $ModuleName -Response $Response
        $Command = $Commands[$FunctionName]
        $Extra   = @{ ErrorAction = 'Stop'; WarningAction = 'SilentlyContinue' }
        if ($Command.Parameters.ContainsKey('Confirm')) { $Extra['Confirm'] = $false }

        $Output = & $FunctionName @Parameters @Extra
        [PSCustomObject]@{ Output = $Output; Calls = (Get-TestHttpCall -ModuleName $ModuleName) }
    }

    function Get-TestRequestBody {
        param ($Call)
        if ($null -eq $Call.Body) { return $null }
        return [System.Text.Encoding]::UTF8.GetString([byte[]]$Call.Body)
    }

    function Get-TestRequestPath {
        param ($Call)
        return (($Call.Uri -replace '^https://[^/?]+', '') -replace '\?.*$', '')
    }

    function Get-TestRequestQuery {
        param ($Call)
        if ($Call.Uri.Contains('?')) { return $Call.Uri.Substring($Call.Uri.IndexOf('?') + 1) }
        return ''
    }

}

AfterAll {
    Remove-Item -Path $TempFile -Force -ErrorAction SilentlyContinue
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the [ $BuildTarget ] generated public functions of [ $ModuleName ] with [ $PesterTestName ]" -Tag @('public') {

    BeforeEach {
        Reset-TestModuleState -ModuleName $ModuleName
        Mock -ModuleName $ModuleName Wait-GitHubRetry { }
        Mock -ModuleName $ModuleName Send-GitHubHttpRequest -MockWith (Get-TestHttpMockScript)
    }

    Context "Endpoint coverage" {

        BeforeAll {
            $SpecPath = Get-TestSpecPath
            $SpecOperations = @()
            if ($SpecPath) {
                $Spec = [System.IO.File]::ReadAllText($SpecPath, [System.Text.Encoding]::UTF8) | ConvertFrom-Json
                $SpecOperations = @(foreach ($PathProperty in $Spec.paths.PSObject.Properties) {
                    foreach ($MethodProperty in $PathProperty.Value.PSObject.Properties) {
                        if ($MethodProperty.Name -in 'get', 'post', 'put', 'patch', 'delete', 'head', 'options', 'trace') {
                            [PSCustomObject]@{ Method = $MethodProperty.Name.ToUpperInvariant(); Path = $PathProperty.Name; OperationId = $MethodProperty.Value.operationId; Key = "$($MethodProperty.Name.ToUpperInvariant()) $($PathProperty.Name)" }
                        }
                    }
                })
                $Spec = $null
            }
            $OperationRows = @($EndpointData.Rows | Where-Object { $_.Category -ne 'Internal' })
        }

        It "The spec & the tracking file were found" {
            $SpecOperations.Count | Should -BeGreaterThan 1000
            $OperationRows.Count | Should -BeGreaterThan 1000
        }

        It "Every spec operation has exactly one row in endpoints.csv with the same method & path" {
            $Rows       = @{}
            foreach ($Row in $OperationRows) { $Key = "$($Row.Method) $($Row.EndpointUri)"; if ($Rows.ContainsKey($Key)) { $Rows[$Key]++ } else { $Rows[$Key] = 1 } }

            $Missing    = @($SpecOperations | Where-Object { -not $Rows.ContainsKey($_.Key) } | ForEach-Object { $_.Key })
            $Duplicate  = @($Rows.Keys | Where-Object { $Rows[$_] -gt 1 })
            $SpecKeys   = @{}
            foreach ($Operation in $SpecOperations) { $SpecKeys[$Operation.Key] = $true }
            $Unknown    = @($Rows.Keys | Where-Object { -not $SpecKeys.ContainsKey($_) })

            $Missing | Should -BeNullOrEmpty -Because "every operation needs a row (missing: $($Missing -join ', '))"
            $Duplicate | Should -BeNullOrEmpty -Because "every operation needs exactly one row (duplicates: $($Duplicate -join ', '))"
            $Unknown | Should -BeNullOrEmpty -Because "rows must exist in the spec (unknown: $($Unknown -join ', '))"
            $OperationRows.Count | Should -Be $SpecOperations.Count
        }

        It "Every row has the operationId of the spec & is complete" {
            $Expected   = @{}
            foreach ($Operation in $SpecOperations) { $Expected[$Operation.Key] = $Operation.OperationId }
            $Wrong      = @($OperationRows | Where-Object { $_.Complete -ne 'Yes' -or $_.OperationId -ne $Expected["$($_.Method) $($_.EndpointUri)"] -or -not $_.Function -or -not $_.Alias } | ForEach-Object { "$($_.Method) $($_.EndpointUri)" })
            $Wrong | Should -BeNullOrEmpty -Because "rows must be complete: $($Wrong -join ', ')"
        }

        It "Every function & alias of the tracking file is exported" {
            $Functions  = @($Module.ExportedFunctions.Keys)
            $Aliases    = @($Module.ExportedAliases.Keys)
            $FunctionSet = @{}; foreach ($Name in $Functions) { $FunctionSet[$Name] = $true }
            $AliasSet    = @{}; foreach ($Name in $Aliases)   { $AliasSet[$Name] = $true }

            $MissingFunctions   = @($OperationRows | Where-Object { -not $FunctionSet.ContainsKey($_.Function) } | ForEach-Object { $_.Function })
            $MissingAliases     = @($OperationRows | Where-Object { -not $AliasSet.ContainsKey($_.Alias) } | ForEach-Object { $_.Alias })
            $WrongAliases       = @($OperationRows | Where-Object { $AliasSet.ContainsKey($_.Alias) } | Where-Object { (Get-Alias -Name $_.Alias -ErrorAction SilentlyContinue).Definition -ne $_.Function } | ForEach-Object { $_.Alias })

            $MissingFunctions | Should -BeNullOrEmpty -Because "functions must be exported: $($MissingFunctions -join ', ')"
            $MissingAliases | Should -BeNullOrEmpty -Because "aliases must be exported: $($MissingAliases -join ', ')"
            $WrongAliases | Should -BeNullOrEmpty -Because "aliases must point to their function: $($WrongAliases -join ', ')"
        }

        It "Every exported function that is not an operation is tracked as Internal" {
            $Tracked    = @{}; foreach ($Row in $EndpointData.Rows) { $Tracked[$Row.Function] = $true }
            $Untracked  = @($Module.ExportedFunctions.Keys | Where-Object { -not $Tracked.ContainsKey($_) })
            $Untracked | Should -BeNullOrEmpty -Because "untracked functions: $($Untracked -join ', ')"
        }

    }

    Context "Naming" {

        It "Every function uses an approved verb that matches the HTTP method & the Verb-GitHubNoun format" {
            $Approved   = @(Get-Verb | ForEach-Object { $_.Verb })
            $VerbMap    = @{ GET = 'Get'; POST = 'New'; PUT = 'Set'; PATCH = 'Set'; DELETE = 'Remove' }
            $Failures   = @(foreach ($Endpoint in $Implemented) {
                $Verb = $Endpoint.FunctionName.Split('-')[0]
                if ($Verb -notin $Approved)                                             { "$($Endpoint.FunctionName): [ $Verb ] is not an approved verb" }
                elseif ($Verb -cne $VerbMap[$Endpoint.HttpMethod])                      { "$($Endpoint.FunctionName): $($Endpoint.HttpMethod) must use $($VerbMap[$Endpoint.HttpMethod])" }
                elseif ($Endpoint.FunctionName -cnotmatch '^(Get|New|Set|Remove)-GitHub[A-Z][A-Za-z0-9]*$') { "$($Endpoint.FunctionName): the name does not match the naming convention" }
            })
            $Failures | Should -BeNullOrEmpty -Because ($Failures -join "`n")
        }

        It "Every alias follows the Get-GH rule" {
            $Failures = @(foreach ($Endpoint in $Implemented) {
                $Verb, $Noun = $Endpoint.FunctionName -split '-', 2
                $Noun = $Noun -replace '^GitHub', ''
                $Expected = if ($Verb -eq 'Get') { "Get-GH$Noun" } else { "Get-GH$Verb$Noun" }
                if ($Endpoint.Alias -cne $Expected) { "$($Endpoint.FunctionName): alias [ $($Endpoint.Alias) ] should be [ $Expected ]" }
            })
            $Failures | Should -BeNullOrEmpty -Because ($Failures -join "`n")
        }

        It "Function & alias names are unique & do not collide with other commands" {
            $Names = @($Implemented.FunctionName) + @($Implemented.Alias)
            $Duplicates = @($Names | Group-Object | Where-Object { $_.Count -gt 1 } | ForEach-Object { $_.Name })
            $Duplicates | Should -BeNullOrEmpty -Because "duplicates: $($Duplicates -join ', ')"

            $Others = @{}
            foreach ($Command in (Get-Command -All -ErrorAction SilentlyContinue | Where-Object { $_.ModuleName -ne $ModuleName })) { $Others[$Command.Name] = $true }
            $Collisions = @($Names | Where-Object { $Others.ContainsKey($_) })
            $Collisions | Should -BeNullOrEmpty -Because "collisions: $($Collisions -join ', ')"
        }

        It "Every parameter is PascalCase & write functions support ShouldProcess" {
            $Failures = @(foreach ($Endpoint in $Implemented) {
                $Command = $Commands[$Endpoint.FunctionName]
                foreach ($Name in $Command.Parameters.Keys) {
                    if ($Name -in $CommonNames) { continue }
                    if ($Name -cnotmatch '^[A-Z][A-Za-z0-9]*$') { "$($Endpoint.FunctionName): parameter [ $Name ] is not PascalCase" }
                }

                $Binding = $Command.ScriptBlock.Attributes | Where-Object { $_ -is [System.Management.Automation.CmdletBindingAttribute] } | Select-Object -First 1
                if ($Endpoint.IsWrite) {
                    if (-not $Binding.SupportsShouldProcess) { "$($Endpoint.FunctionName): a write function must support ShouldProcess" }
                    $Impact = if ($Endpoint.HttpMethod -eq 'DELETE') { 'High' } else { 'Medium' }
                    if ([string]$Binding.ConfirmImpact -ne $Impact) { "$($Endpoint.FunctionName): ConfirmImpact should be $Impact" }
                }
                elseif ($Command.Parameters.ContainsKey('WhatIf')) { "$($Endpoint.FunctionName): a GET function must not support ShouldProcess" }
            })
            $Failures | Should -BeNullOrEmpty -Because ($Failures -join "`n")
        }

        It "Every function has the Accept parameter & AllResults only exists on functions that can page" {
            $Failures = @(foreach ($Endpoint in $Implemented) {
                $Command = $Commands[$Endpoint.FunctionName]
                if (-not $Command.Parameters.ContainsKey('Accept')) { "$($Endpoint.FunctionName): has no -Accept" }
                if ($Command.Parameters.ContainsKey('AllResults') -and $Endpoint.HttpMethod -ne 'GET') { "$($Endpoint.FunctionName): -AllResults on a write function" }
            })
            $Failures | Should -BeNullOrEmpty -Because ($Failures -join "`n")
        }

    }

    Context "Request construction for every endpoint" {

        It "[ <Category> ] functions send the expected method & path" -ForEach $CategoryData {

            $Failures = [System.Collections.Generic.List[string]]::new()

            foreach ($Endpoint in ($Implemented | Where-Object { $_.Category -eq $Category })) {

                $Name       = $Endpoint.FunctionName
                $Command    = $Commands[$Name]
                if (-not $Command) { $Failures.Add("$Name : the function is not exported"); continue }

                try {
                    $Parameters = Get-TestCallParameter -Command $Command
                    $Status     = if ($Endpoint.IsBoolean) { 204 } else { 200 }
                    $Body       = if ($Endpoint.IsBoolean) { $null } else { '{}' }
                    $Run        = Invoke-TestFunction -FunctionName $Name -Parameters $Parameters -Response @((New-TestHttpResponse -StatusCode $Status -Body $Body))
                }
                catch {
                    $Failures.Add("$Name : threw [ $($_.Exception.Message) ] with parameters [ $($Parameters.Keys -join ', ') ]")
                    continue
                }

                if ($Run.Calls.Count -ne 1) { $Failures.Add("$Name : sent $($Run.Calls.Count) requests instead of 1"); continue }

                $Call = $Run.Calls[0]
                $Path = Get-TestRequestPath -Call $Call
                $RequestHost = ($Call.Uri -replace '^https://([^/?]+).*$', '$1')
                $ExpectedHost = if ($Endpoint.IsUpload) { 'uploads.github.com' } else { 'api.github.com' }

                if ([string]$Call.Method -cne $Endpoint.HttpMethod)             { $Failures.Add("$Name : method [ $($Call.Method) ] should be [ $($Endpoint.HttpMethod) ]") }
                if ($Path -notmatch $Endpoint.PathPattern)                      { $Failures.Add("$Name : path [ $Path ] does not match [ $($Endpoint.EndpointUri) ]") }
                if ($RequestHost -ne $ExpectedHost)                          { $Failures.Add("$Name : host [ $RequestHost ] should be [ $ExpectedHost ]") }
                if ($Endpoint.IsBoolean -and $Run.Output -ne $true)             { $Failures.Add("$Name : a 204 response should return `$true") }
                if ($Call.Headers['X-GitHub-Api-Version'] -ne '2026-03-10')     { $Failures.Add("$Name : the API version header is missing") }
            }

            $Failures | Should -BeNullOrEmpty -Because ($Failures -join "`n")
        }

        It "Boolean endpoints return `$false for a 404 response" {
            $Boolean = @($Implemented | Where-Object { $_.IsBoolean })
            $Boolean.Count | Should -BeGreaterThan 5

            $Failures = @(foreach ($Endpoint in $Boolean) {
                $Run = Invoke-TestFunction -FunctionName $Endpoint.FunctionName -Parameters (Get-TestCallParameter -Command $Commands[$Endpoint.FunctionName]) -Response @((New-TestHttpResponse -StatusCode 404 -Body @{ message = 'Not Found' }))
                if ($Run.Output -ne $false) { "$($Endpoint.FunctionName) returned [ $($Run.Output) ]" }
            })
            $Failures | Should -BeNullOrEmpty -Because ($Failures -join "`n")
        }

    }

    Context "Request details of representative endpoints" {

        It "Get-GitHubRepositoryForOrg sends query parameters" {
            $Run = Invoke-TestFunction -FunctionName 'Get-GitHubRepositoryForOrg' -Parameters @{ Org = 'x'; Type = 'public'; PerPage = 5 }
            $Run.Calls[0].Method | Should -Be 'GET'
            $Run.Calls[0].Uri | Should -Be 'https://api.github.com/orgs/x/repos?per_page=5&type=public'
            $Run.Calls[0].Headers['Accept'] | Should -Be 'application/vnd.github+json'
            $Run.Calls[0].Body | Should -BeNullOrEmpty
        }

        It "Only bound parameters are sent" {
            $Run = Invoke-TestFunction -FunctionName 'Get-GitHubRepositoryForOrg' -Parameters @{ Org = 'x' }
            $Run.Calls[0].Uri | Should -Be 'https://api.github.com/orgs/x/repos'
        }

        It "Path values with a slash keep the slash & other characters are escaped" {
            $Run = Invoke-TestFunction -FunctionName 'Get-GitHubRepositoryContent' -Parameters @{ Owner = 'o'; Repo = 'r'; Path = 'src/a b.txt' }
            $Run.Calls[0].Uri | Should -Be 'https://api.github.com/repos/o/r/contents/src/a%20b.txt'
        }

        It "New-GitHubRepositoryForAuthenticatedUser sends a JSON body from parameters" {
            $Run = Invoke-TestFunction -FunctionName 'New-GitHubRepositoryForAuthenticatedUser' -Parameters @{ Name = 'n'; Private = [System.Management.Automation.SwitchParameter]::Present }
            $Run.Calls[0].Method | Should -Be 'POST'
            $Run.Calls[0].Uri | Should -Be 'https://api.github.com/user/repos'
            $Run.Calls[0].ContentType | Should -BeLike 'application/json*'
            Get-TestRequestBody -Call $Run.Calls[0] | Should -Be '{"name":"n","private":true}'
        }

        It "A switch that is explicitly set to false sends false" {
            $Run = Invoke-TestFunction -FunctionName 'Set-GitHubRepository' -Parameters @{ Owner = 'o'; Repo = 'r'; Private = $false }
            $Run.Calls[0].Method | Should -Be 'PATCH'
            Get-TestRequestBody -Call $Run.Calls[0] | Should -Be '{"private":false}'
        }

        It "Parameters override the keys of -Body & other keys are kept" {
            $Run = Invoke-TestFunction -FunctionName 'New-GitHubRepositoryForAuthenticatedUser' -Parameters @{ Body = @{ name = 'a'; description = 'd' }; Name = 'b' }
            $Json = Get-TestRequestBody -Call $Run.Calls[0] | ConvertFrom-Json
            $Json.name | Should -Be 'b'
            $Json.description | Should -Be 'd'
        }

        It "-Body alone is sent as it is" {
            $Run = Invoke-TestFunction -FunctionName 'New-GitHubRepositoryForAuthenticatedUser' -Parameters @{ Body = [pscustomobject]@{ name = 'a' } }
            Get-TestRequestBody -Call $Run.Calls[0] | Should -Be '{"name":"a"}'
        }

        It "Functions with required body properties have a Default & a Body parameter set" {
            $Command = $Commands['New-GitHubRepositoryForAuthenticatedUser']
            @($Command.ParameterSets.Name) | Should -Contain 'Default'
            @($Command.ParameterSets.Name) | Should -Contain 'Body'
            { & 'New-GitHubRepositoryForAuthenticatedUser' -Description 'only' -Confirm:$false -ErrorAction Stop } | Should -Throw
        }

        It "Array parameters of a query are sent as repeated keys" {
            $Run = Invoke-TestFunction -FunctionName 'Get-GitHubOrganizationPatGrants' -Parameters @{ Org = 'o'; Owner = @('a', 'b') }
            Get-TestRequestQuery -Call $Run.Calls[0] | Should -Be 'owner=a&owner=b'
        }

        It "Date time query parameters are sent as UTC ISO 8601" {
            $Run = Invoke-TestFunction -FunctionName 'Get-GitHubIssueList' -Parameters @{ Since = (New-Object -TypeName System.DateTime -ArgumentList 2025, 1, 2, 3, 4, 5, ([System.DateTimeKind]::Utc)) }
            Get-TestRequestQuery -Call $Run.Calls[0] | Should -Be 'since=2025-01-02T03%3A04%3A05Z'
        }

        It "The upload operation uses the uploads uri & sends the file" {
            $Name = Get-TestOperationFunction -OperationId 'repos/upload-release-asset'
            $Run  = Invoke-TestFunction -FunctionName $Name -Parameters @{ Owner = 'o'; Repo = 'r'; ReleaseId = 7; Name = 'a b.zip'; InFile = $TempFile }
            $Run.Calls[0].Method | Should -Be 'POST'
            $Run.Calls[0].Uri | Should -Be 'https://uploads.github.com/repos/o/r/releases/7/assets?name=a%20b.zip'
            $Run.Calls[0].ContentType | Should -Be 'application/octet-stream'
            [System.BitConverter]::ToString([byte[]]$Run.Calls[0].Body) | Should -Be '01-02-03-04-05'
        }

        It "The upload operation accepts another content type" {
            $Name = Get-TestOperationFunction -OperationId 'repos/upload-release-asset'
            $Run  = Invoke-TestFunction -FunctionName $Name -Parameters @{ Owner = 'o'; Repo = 'r'; ReleaseId = 7; Name = 'a.zip'; InFile = $TempFile; ContentType = 'application/zip' }
            $Run.Calls[0].ContentType | Should -Be 'application/zip'
        }

        It "A check operation returns true for 204 & false for 404" {
            $Name = Get-TestOperationFunction -OperationId 'activity/check-repo-is-starred-by-authenticated-user'
            (Invoke-TestFunction -FunctionName $Name -Parameters @{ Owner = 'o'; Repo = 'r' } -Response @((New-TestHttpResponse -StatusCode 204))).Output | Should -Be $true
            (Invoke-TestFunction -FunctionName $Name -Parameters @{ Owner = 'o'; Repo = 'r' } -Response @((New-TestHttpResponse -StatusCode 404 -Body @{ message = 'Not Found' }))).Output | Should -Be $false
        }

        It "A text body is sent as text with its content type" {
            $Name = Get-TestOperationFunction -OperationId 'markdown/render-raw'
            $Run  = Invoke-TestFunction -FunctionName $Name -Parameters @{ Body = '# Title' } -Response @((New-TestHttpResponse -StatusCode 200 -Body '<h1>Title</h1>' -ContentType 'text/html'))
            Get-TestRequestBody -Call $Run.Calls[0] | Should -Be '# Title'
            $Run.Calls[0].ContentType | Should -Be 'text/plain'
            $Run.Output | Should -Be '<h1>Title</h1>'
        }

        It "An operation that accepts an array body sends the properties or the raw array" {
            $Name = Get-TestOperationFunction -OperationId 'issues/add-labels'
            $Run  = Invoke-TestFunction -FunctionName $Name -Parameters @{ Owner = 'o'; Repo = 'r'; IssueNumber = 3; Labels = @('bug', 'x') }
            Get-TestRequestPath -Call $Run.Calls[0] | Should -Be '/repos/o/r/issues/3/labels'
            Get-TestRequestBody -Call $Run.Calls[0] | Should -Be '{"labels":["bug","x"]}'

            $Run = Invoke-TestFunction -FunctionName $Name -Parameters @{ Owner = 'o'; Repo = 'r'; IssueNumber = 3; Body = @('a', 'b') }
            Get-TestRequestBody -Call $Run.Calls[0] | Should -Be '["a","b"]'
        }

        It "-Accept is sent as the Accept header" {
            $Run = Invoke-TestFunction -FunctionName 'Get-GitHubRepository' -Parameters @{ Owner = 'o'; Repo = 'r'; Accept = 'application/vnd.github.raw+json' }
            $Run.Calls[0].Headers['Accept'] | Should -Be 'application/vnd.github.raw+json'
        }

        It "Path parameters are bound from the pipeline by property name" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body '{}')
            $null = [pscustomobject]@{ Owner = 'o'; Repo = 'r' } | Get-GitHubRepository
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Uri | Should -Be 'https://api.github.com/repos/o/r'
        }

        It "-AllResults requests 100 items per page & follows the Link header" {
            $First  = New-TestHttpResponse -Body @(@{ id = 1 }, @{ id = 2 }) -Headers @{ Link = '<https://api.github.com/orgs/x/repos?per_page=100&page=2>; rel="next"' }
            $Second = New-TestHttpResponse -Body @(@{ id = 3 })
            $Run    = Invoke-TestFunction -FunctionName 'Get-GitHubRepositoryForOrg' -Parameters @{ Org = 'x'; AllResults = [System.Management.Automation.SwitchParameter]::Present } -Response @($First, $Second)
            $Run.Calls.Count | Should -Be 2
            $Run.Calls[0].Uri | Should -Be 'https://api.github.com/orgs/x/repos?per_page=100'
            @($Run.Output).Count | Should -Be 3
        }

        It "-AllResults does not override an explicit per page value" {
            $Run = Invoke-TestFunction -FunctionName 'Get-GitHubRepositoryForOrg' -Parameters @{ Org = 'x'; PerPage = 10; AllResults = [System.Management.Automation.SwitchParameter]::Present }
            $Run.Calls[0].Uri | Should -Be 'https://api.github.com/orgs/x/repos?per_page=10'
        }

        It "Wrapped list responses are unwrapped with -AllResults using the pagination property" {
            $Name = Get-TestOperationFunction -OperationId 'actions/list-artifacts-for-repo'
            $Run  = Invoke-TestFunction -FunctionName $Name -Parameters @{ Owner = 'o'; Repo = 'r'; AllResults = [System.Management.Automation.SwitchParameter]::Present } -Response @((New-TestHttpResponse -Body @{ total_count = 2; artifacts = @(@{ id = 1 }, @{ id = 2 }) }))
            @($Run.Output).Count | Should -Be 2
            @($Run.Output)[0].id | Should -Be 1
        }

        It "Without -AllResults the response is returned unchanged" {
            $Name = Get-TestOperationFunction -OperationId 'actions/list-artifacts-for-repo'
            $Run  = Invoke-TestFunction -FunctionName $Name -Parameters @{ Owner = 'o'; Repo = 'r' } -Response @((New-TestHttpResponse -Body @{ total_count = 2; artifacts = @(@{ id = 1 }, @{ id = 2 }) }))
            $Run.Output.total_count | Should -Be 2
        }

        It "A deprecated endpoint writes a warning" {
            $Deprecated = @($Implemented | Where-Object { $_.IsDeprecated -and -not $_.IsWrite } | Select-Object -First 1)
            $Deprecated.Count | Should -Be 1
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body '{}')
            $Parameters = Get-TestCallParameter -Command $Commands[$Deprecated[0].FunctionName]
            $null = & $Deprecated[0].FunctionName @Parameters -WarningVariable DeprecationWarning -WarningAction SilentlyContinue
            "$DeprecationWarning" | Should -BeLike '*deprecated*'
        }

        It "An API error is returned as an error record with the status code" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 404 -Body @{ message = 'Not Found'; documentation_url = 'https://docs.github.com' })
            { Get-GitHubRepository -Owner 'o' -Repo 'r' -ErrorAction Stop } | Should -Throw '*404*'
        }

    }

    Context "-WhatIf" {

        It "A sample of write functions sends nothing with -WhatIf" {
            $AllWrites  = @($Implemented | Where-Object { $_.IsWrite })
            $AllWrites.Count | Should -BeGreaterThan 400

            # Every 6th write function (all methods are covered)
            $Writes     = @(for ($Index = 0; $Index -lt $AllWrites.Count; $Index += 6) { $AllWrites[$Index] })

            $Failures = [System.Collections.Generic.List[string]]::new()
            foreach ($Endpoint in $Writes) {
                try {
                    Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body '{}')
                    $Parameters = Get-TestCallParameter -Command $Commands[$Endpoint.FunctionName]
                    $null = & $Endpoint.FunctionName @Parameters -WhatIf -ErrorAction Stop -WarningAction SilentlyContinue
                    $Calls = (Get-TestHttpCall -ModuleName $ModuleName)
                    if ($Calls.Count -ne 0) { $Failures.Add("$($Endpoint.FunctionName) sent a request with -WhatIf") }
                }
                catch { $Failures.Add("$($Endpoint.FunctionName) threw: $($_.Exception.Message)") }
            }
            $Failures | Should -BeNullOrEmpty -Because ($Failures -join "`n")
        }

        It "-Confirm:`$false runs the request" {
            $Run = Invoke-TestFunction -FunctionName 'Remove-GitHubRepository' -Parameters @{ Owner = 'o'; Repo = 'r' } -Response @((New-TestHttpResponse -StatusCode 204))
            $Run.Calls.Count | Should -Be 1
            $Run.Calls[0].Method | Should -Be 'DELETE'
        }

    }

    Context "Comment based help" {

        It "Every function has a synopsis, a description, an example, & a help entry for every parameter" {
            # The comment based help block is parsed directly, Ast.GetHelpContent() takes about a second per function
            $Failures = [System.Collections.Generic.List[string]]::new()

            foreach ($Endpoint in $Implemented) {
                $Command = $Commands[$Endpoint.FunctionName]
                $Text    = $Command.ScriptBlock.Ast.Extent.Text
                $Start   = $Text.IndexOf('<#')
                $End     = $Text.IndexOf('#>')
                if ($Start -lt 0 -or $End -lt $Start) { $Failures.Add("$($Endpoint.FunctionName): no comment based help"); continue }

                $Sections = @{}
                $Current  = $null
                foreach ($Line in $Text.Substring($Start + 2, $End - $Start - 2).Split("`n")) {
                    if ($Line -match '^\s*\.([A-Z]+)(?:\s+(\S.*))?\s*$') {
                        $Keyword = $Matches[1]
                        $Key = if ($Keyword -eq 'PARAMETER') { "PARAMETER $($Matches[2].Trim().ToUpperInvariant())" } else { $Keyword }
                        if (-not $Sections.ContainsKey($Key)) { $Sections[$Key] = New-Object -TypeName System.Text.StringBuilder }
                        else { [void]$Sections[$Key].Append('|') }
                        $Current = $Sections[$Key]
                    }
                    elseif ($Current) { [void]$Current.Append($Line.Trim()) }
                }

                foreach ($Keyword in 'SYNOPSIS', 'DESCRIPTION', 'EXAMPLE', 'NOTES', 'LINK') {
                    if (-not $Sections.ContainsKey($Keyword) -or -not $Sections[$Keyword].ToString().Trim('|').Trim()) { $Failures.Add("$($Endpoint.FunctionName): no $Keyword") }
                }

                foreach ($Name in $Command.Parameters.Keys) {
                    if ($Name -in $CommonNames) { continue }
                    $Key = "PARAMETER $($Name.ToUpperInvariant())"
                    if (-not $Sections.ContainsKey($Key) -or -not $Sections[$Key].ToString().Trim()) { $Failures.Add("$($Endpoint.FunctionName): no help for parameter [ $Name ]") }
                }
                foreach ($Key in @($Sections.Keys | Where-Object { $_ -like 'PARAMETER *' })) {
                    $Name = $Key.Substring(10)
                    if (-not ($Command.Parameters.Keys | Where-Object { $_.ToUpperInvariant() -eq $Name })) { $Failures.Add("$($Endpoint.FunctionName): help for the unknown parameter [ $Name ]") }
                }
            }
            $Failures | Should -BeNullOrEmpty -Because ($Failures | Select-Object -First 50 | Out-String)
        }

        It "The help system reads the help of a sample of generated functions" {
            foreach ($Name in 'Get-GitHubRepositoryForOrg', 'New-GitHubRepositoryForAuthenticatedUser', 'Remove-GitHubRepository', 'Get-GitHubRepositoryContent') {
                $Help = Get-Help -Name $Name -Full
                $Help.Synopsis | Should -Not -BeNullOrEmpty
                @($Help.examples.example).Count | Should -BeGreaterThan 0
                @($Help.parameters.parameter).Count | Should -BeGreaterThan 2
            }
            $Help = Get-Help -Name 'Get-GitHubRepositoryForOrg' -Full
            ($Help.parameters.parameter | Where-Object { $_.name -eq 'Org' }).required | Should -Be 'true'
        }

        It "Help text is ASCII" {
            $Failures = @(foreach ($Endpoint in $Implemented) {
                if ($Commands[$Endpoint.FunctionName].ScriptBlock.Ast.Extent.Text -match '[^\x00-\x7F]') { $Endpoint.FunctionName }
            })
            $Failures | Should -BeNullOrEmpty
        }

    }

}