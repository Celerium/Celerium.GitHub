<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Invoke-GitHubRequest.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for Invoke-GitHubRequest request building, headers, bodies & response parsing

.DESCRIPTION
    Send-GitHubHttpRequest & Wait-GitHubRetry are mocked, no network calls are made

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
    $Methods = 'GET', 'POST', 'PUT', 'PATCH', 'DELETE' | ForEach-Object { @{ Method = $_ } }
}

Describe "Testing Invoke-GitHubRequest requests & responses with [ $PesterTestName ]" -Tag @('ApiCalls', 'Invoke') {

    BeforeEach {
        Reset-TestModuleState -ModuleName $ModuleName
        Mock -ModuleName $ModuleName Wait-GitHubRetry { }
        Mock -ModuleName $ModuleName Send-GitHubHttpRequest -MockWith (Get-TestHttpMockScript)

        $OkResponse = New-TestHttpResponse -Body @{ ok = $true }
        Set-TestHttpQueue -ModuleName $ModuleName -Response $OkResponse, $OkResponse, $OkResponse, $OkResponse
    }

    AfterEach {
        [Environment]::SetEnvironmentVariable('GITHUB_TOKEN', $null)
        [Environment]::SetEnvironmentVariable('GH_TOKEN', $null)
    }

    Context "Uri building" {

        It "Sends a GET to the default base uri" {
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            $Call = (Get-TestHttpCall -ModuleName $ModuleName)[0]
            $Call.Method    | Should -Be 'GET'
            $Call.Uri       | Should -Be 'https://api.github.com/zen'
        }

        It "Adds a leading slash when the path has none" {
            Invoke-GitHubRequest -Path 'zen' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Uri | Should -Be 'https://api.github.com/zen'
        }

        It "Resolves path parameters & builds the query string" {
            Invoke-GitHubRequest -Path '/repos/{owner}/{repo}/issues' -PathParameters @{ owner = 'octocat'; repo = 'Hello World' } -Query @{ state = 'open'; per_page = 100; labels = 'a', 'b'; since = $null } | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Uri | Should -Be 'https://api.github.com/repos/octocat/Hello%20World/issues?labels=a&labels=b&per_page=100&state=open'
        }

        It "Supports comma separated query values" {
            Invoke-GitHubRequest -Path '/x' -Query @{ labels = 'a', 'b' } -CommaSeparatedQuery 'labels' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Uri | Should -Be 'https://api.github.com/x?labels=a,b'
        }

        It "Keeps slashes in path parameters" {
            Invoke-GitHubRequest -Path '/repos/{owner}/{repo}/contents/{path}' -PathParameters @{ owner = 'o'; repo = 'r'; path = 'docs/read me.md' } | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Uri | Should -Be 'https://api.github.com/repos/o/r/contents/docs/read%20me.md'
        }

        It "Throws when a path parameter is missing & sends nothing" {
            { Invoke-GitHubRequest -Path '/repos/{owner}/{repo}' -PathParameters @{ owner = 'o' } } | Should -Throw '*repo*'
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 0
        }

        It "Uses an absolute https url as is & appends the query with &" {
            Invoke-GitHubRequest -Path 'https://api.github.com/search/issues?q=a' -Query @{ per_page = 5 } | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Uri | Should -Be 'https://api.github.com/search/issues?q=a&per_page=5'
        }

        It "Rejects a non https url" {
            { Invoke-GitHubRequest -Path 'http://api.github.com/zen' } | Should -Throw '*https*'
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 0
        }

        It "Keeps the path of a GitHub Enterprise Server base uri" {
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3/'
            Invoke-GitHubRequest -Path '/repos/{owner}/{repo}' -PathParameters @{ owner = 'o'; repo = 'r' } | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Uri | Should -Be 'https://ghe.example.com/api/v3/repos/o/r'
        }

        It "Uses the upload uri with -UseUploadUri" {
            Invoke-GitHubRequest -Method POST -Path '/repos/{owner}/{repo}/releases/{release_id}/assets' -PathParameters @{ owner = 'o'; repo = 'r'; release_id = 1 } -UseUploadUri -Body ([byte[]](1)) | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Uri | Should -Be 'https://uploads.github.com/repos/o/r/releases/1/assets'
        }

        It "Sends the configured timeout" {
            Initialize-GitHubModuleSettings -TimeoutSeconds 42
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            Should -Invoke -ModuleName $ModuleName Send-GitHubHttpRequest -Times 1 -Exactly -ParameterFilter { $TimeoutSeconds -eq 42 }
        }

    }

    Context "Headers & authentication" {

        It "Sends Accept, X-GitHub-Api-Version & User-Agent without a token" {
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            $Headers = (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers
            $Headers['Accept']                  | Should -Be 'application/vnd.github+json'
            $Headers['X-GitHub-Api-Version']    | Should -Be '2026-03-10'
            $Headers['User-Agent']              | Should -Match '^Celerium\.GitHub/\d+\.\d+\.\d+ \(PowerShell '
            $Headers.ContainsKey('Authorization') | Should -BeFalse
        }

        It "Overrides Accept" {
            Invoke-GitHubRequest -Path '/x' -Accept 'application/vnd.github.diff' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers['Accept'] | Should -Be 'application/vnd.github.diff'
        }

        It "Changes the API version with Initialize-GitHubModuleSettings" {
            Initialize-GitHubModuleSettings -ApiVersion '2022-11-28'
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers['X-GitHub-Api-Version'] | Should -Be '2022-11-28'
        }

        It "Changes the user agent with Initialize-GitHubModuleSettings" {
            Initialize-GitHubModuleSettings -UserAgent 'MyTool/1.0'
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers['User-Agent'] | Should -Be 'MyTool/1.0'
        }

        It "Adds extra headers but never overrides Authorization" {
            Add-GitHubApiKey -ApiKey 'stored-token'
            Invoke-GitHubRequest -Path '/zen' -Headers @{ 'X-Custom' = 'yes'; 'Authorization' = 'Bearer evil' } | Out-Null
            $Headers = (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers
            $Headers['X-Custom']        | Should -Be 'yes'
            $Headers['Authorization']   | Should -Be 'Bearer stored-token'
        }

        It "Sends the stored token as a Bearer token" {
            Add-GitHubApiKey -ApiKey 'stored-token'
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers['Authorization'] | Should -Be 'Bearer stored-token'
        }

        It "Prefers the stored token over GITHUB_TOKEN & GH_TOKEN" {
            [Environment]::SetEnvironmentVariable('GITHUB_TOKEN', 'env-github')
            [Environment]::SetEnvironmentVariable('GH_TOKEN', 'env-gh')
            Add-GitHubApiKey -ApiKey 'stored-token'
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers['Authorization'] | Should -Be 'Bearer stored-token'
        }

        It "Uses GITHUB_TOKEN before GH_TOKEN" {
            [Environment]::SetEnvironmentVariable('GITHUB_TOKEN', 'env-github')
            [Environment]::SetEnvironmentVariable('GH_TOKEN', 'env-gh')
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers['Authorization'] | Should -Be 'Bearer env-github'
        }

        It "Uses GH_TOKEN when it is the only token" {
            [Environment]::SetEnvironmentVariable('GH_TOKEN', 'env-gh')
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers['Authorization'] | Should -Be 'Bearer env-gh'
        }

        It "Reports the token source in the verbose stream without the token" {
            [Environment]::SetEnvironmentVariable('GH_TOKEN', 'env-gh-secret')
            $Verbose = Invoke-GitHubRequest -Path '/zen' -OperationId 'meta/zen' -Verbose 4>&1 | Where-Object { $_ -is [System.Management.Automation.VerboseRecord] } | ForEach-Object { $_.Message }
            ($Verbose -join "`n") | Should -Match 'Authentication source: GH_TOKEN'
            ($Verbose -join "`n") | Should -Match '\[meta/zen\] GET https://api\.github\.com/zen'
            ($Verbose -join "`n") | Should -Not -Match 'env-gh-secret'
        }

        It "Redacts the token in the debug stream" {
            Add-GitHubApiKey -ApiKey 'super-secret-token'
            # Module functions read the global preference variable, not the one of the test scope
            $OriginalPreference = $global:DebugPreference
            $global:DebugPreference = 'Continue'
            try     { $Debug = Invoke-GitHubRequest -Path '/zen' 5>&1 | Where-Object { $_ -is [System.Management.Automation.DebugRecord] } | ForEach-Object { $_.Message } }
            finally { $global:DebugPreference = $OriginalPreference }
            ($Debug -join "`n") | Should -Match 'Authorization: \[REDACTED\]'
            ($Debug -join "`n") | Should -Match 'X-GitHub-Api-Version: 2026-03-10'
            ($Debug -join "`n") | Should -Not -Match 'super-secret-token'
        }

        It "Does not send the token to a different host" {
            Add-GitHubApiKey -ApiKey 'stored-token'
            Invoke-GitHubRequest -Path 'https://example.org/data' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers.ContainsKey('Authorization') | Should -BeFalse
        }

        It "Sends the token to the configured GitHub Enterprise Server host" {
            Add-GitHubApiKey -ApiKey 'stored-token'
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3'
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers['Authorization'] | Should -Be 'Bearer stored-token'
        }

    }

    Context "Request bodies" {

        It "Sends no body & no content type for a GET" {
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            $Call = (Get-TestHttpCall -ModuleName $ModuleName)[0]
            $Call.Body          | Should -BeNullOrEmpty
            $Call.ContentType   | Should -BeNullOrEmpty
        }

        It "Converts a hashtable to compact UTF-8 JSON" {
            Invoke-GitHubRequest -Method POST -Path '/x' -Body @{ title = 'Bug' } | Out-Null
            $Call = (Get-TestHttpCall -ModuleName $ModuleName)[0]
            [System.Text.Encoding]::UTF8.GetString($Call.Body) | Should -BeExactly '{"title":"Bug"}'
            $Call.ContentType | Should -Be 'application/json; charset=utf-8'
        }

        It "Converts nested objects" {
            Invoke-GitHubRequest -Method POST -Path '/x' -Body @{ a = @{ b = @{ c = 1 } } } | Out-Null
            [System.Text.Encoding]::UTF8.GetString((Get-TestHttpCall -ModuleName $ModuleName)[0].Body) | Should -BeExactly '{"a":{"b":{"c":1}}}'
        }

        It "Converts a pscustomobject" {
            Invoke-GitHubRequest -Method POST -Path '/x' -Body ([pscustomobject]@{ name = 'n' }) | Out-Null
            [System.Text.Encoding]::UTF8.GetString((Get-TestHttpCall -ModuleName $ModuleName)[0].Body) | Should -BeExactly '{"name":"n"}'
        }

        It "Keeps single element arrays as arrays" {
            Invoke-GitHubRequest -Method POST -Path '/x' -Body @{ labels = @('bug') } | Out-Null
            [System.Text.Encoding]::UTF8.GetString((Get-TestHttpCall -ModuleName $ModuleName)[0].Body) | Should -BeExactly '{"labels":["bug"]}'
        }

        It "Keeps a single element root array as an array" {
            Invoke-GitHubRequest -Method POST -Path '/x' -Body @('only') | Out-Null
            [System.Text.Encoding]::UTF8.GetString((Get-TestHttpCall -ModuleName $ModuleName)[0].Body) | Should -BeExactly '["only"]'
        }

        It "Keeps an empty array property" {
            Invoke-GitHubRequest -Method PATCH -Path '/x' -Body @{ assignees = @() } | Out-Null
            [System.Text.Encoding]::UTF8.GetString((Get-TestHttpCall -ModuleName $ModuleName)[0].Body) | Should -BeExactly '{"assignees":[]}'
        }

        It "Sends booleans & numbers as JSON values" {
            Invoke-GitHubRequest -Method POST -Path '/x' -Body ([ordered]@{ private = $false; count = 3 }) | Out-Null
            [System.Text.Encoding]::UTF8.GetString((Get-TestHttpCall -ModuleName $ModuleName)[0].Body) | Should -BeExactly '{"private":false,"count":3}'
        }

        It "Encodes non ASCII text as UTF-8" {
            Invoke-GitHubRequest -Method POST -Path '/x' -Body "caf$([char]0x00E9)" -ContentType 'text/plain; charset=utf-8' | Out-Null
            $Call = (Get-TestHttpCall -ModuleName $ModuleName)[0]
            [System.BitConverter]::ToString($Call.Body) | Should -Be '63-61-66-C3-A9'
        }

        It "Sends a string body as is with the given content type" {
            Invoke-GitHubRequest -Method POST -Path '/markdown/raw' -Body '# Title' -ContentType 'text/x-markdown' | Out-Null
            $Call = (Get-TestHttpCall -ModuleName $ModuleName)[0]
            [System.Text.Encoding]::UTF8.GetString($Call.Body) | Should -BeExactly '# Title'
            $Call.ContentType | Should -Be 'text/x-markdown'
        }

        It "Sends a byte array raw" {
            Invoke-GitHubRequest -Method POST -Path '/x' -Body ([byte[]](1, 2, 3, 255)) | Out-Null
            $Call = (Get-TestHttpCall -ModuleName $ModuleName)[0]
            [System.BitConverter]::ToString($Call.Body) | Should -Be '01-02-03-FF'
            $Call.ContentType | Should -Be 'application/octet-stream'
        }

        It "Sends the bytes of -InFile" {
            $File = Join-Path -Path $TestDrive -ChildPath 'asset.bin'
            [System.IO.File]::WriteAllBytes($File, [byte[]](9, 8, 7, 0, 255))
            Invoke-GitHubRequest -Method POST -Path '/x' -InFile $File -UseUploadUri | Out-Null
            $Call = (Get-TestHttpCall -ModuleName $ModuleName)[0]
            [System.BitConverter]::ToString($Call.Body) | Should -Be '09-08-07-00-FF'
            $Call.ContentType | Should -Be 'application/octet-stream'
        }

        It "Uses the content type given with -InFile" {
            $File = Join-Path -Path $TestDrive -ChildPath 'asset.zip'
            [System.IO.File]::WriteAllBytes($File, [byte[]](1))
            Invoke-GitHubRequest -Method POST -Path '/x' -InFile $File -ContentType 'application/zip' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].ContentType | Should -Be 'application/zip'
        }

        It "Throws when -InFile does not exist" {
            { Invoke-GitHubRequest -Method POST -Path '/x' -InFile (Join-Path -Path $TestDrive -ChildPath 'missing.bin') } | Should -Throw '*not found*'
        }

        It "Throws when -Body & -InFile are used together" {
            $File = Join-Path -Path $TestDrive -ChildPath 'both.bin'
            [System.IO.File]::WriteAllBytes($File, [byte[]](1))
            { Invoke-GitHubRequest -Method POST -Path '/x' -Body @{ a = 1 } -InFile $File } | Should -Throw '*not both*'
        }

        It "Uses the configured JSON depth" {
            Initialize-GitHubModuleSettings -JsonConversionDepth 1
            Invoke-GitHubRequest -Method POST -Path '/x' -Body @{ a = @{ b = @{ c = 1 } } } -WarningAction SilentlyContinue | Out-Null
            [System.Text.Encoding]::UTF8.GetString((Get-TestHttpCall -ModuleName $ModuleName)[0].Body) | Should -Not -Be '{"a":{"b":{"c":1}}}'
        }

    }

    Context "HTTP methods" {

        It "Sends a [ <Method> ] request" -ForEach $Methods {
            Invoke-GitHubRequest -Method $Method -Path '/x' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Method | Should -Be $Method
        }

        It "Rejects an unsupported method" {
            { Invoke-GitHubRequest -Method HEAD -Path '/x' } | Should -Throw
        }

        It "Has the alias [ Get-GHInvokeRequest ]" {
            Get-GHInvokeRequest -Path '/zen' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
        }

    }

    Context "Response parsing" {

        It "Returns a JSON object once" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ id = 7; name = 'repo' })
            $Result = @(Invoke-GitHubRequest -Path '/repos/o/r')
            $Result.Count   | Should -Be 1
            $Result[0].id   | Should -Be 7
            $Result[0].name | Should -Be 'repo'
        }

        It "Streams the elements of a JSON array" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @(@{ n = 1 }, @{ n = 2 }, @{ n = 3 }))
            $Result = @(Invoke-GitHubRequest -Path '/x')
            $Result.Count   | Should -Be 3
            $Result[2].n    | Should -Be 3
        }

        It "Streams a one element JSON array as one object" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body '[{"n":1}]')
            $Result = @(Invoke-GitHubRequest -Path '/x')
            $Result.Count   | Should -Be 1
            $Result[0].n    | Should -Be 1
        }

        It "Returns nothing for an empty JSON array" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body '[]')
            @(Invoke-GitHubRequest -Path '/x').Count | Should -Be 0
        }

        It "Returns nothing for a 204" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 204)
            @(Invoke-GitHubRequest -Method DELETE -Path '/x').Count | Should -Be 0
        }

        It "Returns nothing for a 200 with an empty body" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 200)
            @(Invoke-GitHubRequest -Path '/x').Count | Should -Be 0
        }

        It "Returns text as a string" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body 'Keep it logically awesome.' -ContentType 'text/plain; charset=utf-8')
            $Result = Invoke-GitHubRequest -Path '/zen'
            $Result | Should -BeOfType [string]
            $Result | Should -Be 'Keep it logically awesome.'
        }

        It "Returns a diff as a string" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body "diff --git a/a b/a`n+x" -ContentType 'application/vnd.github.diff; charset=utf-8')
            $Result = Invoke-GitHubRequest -Path '/repos/o/r/pulls/1' -Accept 'application/vnd.github.diff'
            $Result | Should -BeOfType [string]
            $Result | Should -Match '^diff --git'
        }

        It "Returns binary content as one byte array" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body ([byte[]](0, 1, 2, 3, 250)) -ContentType 'application/zip')
            $Result = Invoke-GitHubRequest -Path '/repos/o/r/zipball'
            , $Result | Should -BeOfType [byte[]]
            $Result.Length | Should -Be 5
            $Result[4] | Should -Be 250
        }

        It "Keeps dates as strings" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body '{"created_at":"2025-01-02T03:04:05Z"}')
            $Result = Invoke-GitHubRequest -Path '/x'
            $Result.created_at | Should -BeOfType [string]
            $Result.created_at | Should -Be '2025-01-02T03:04:05Z'
        }

        It "Writes the response to -OutFile & returns the file" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body ([byte[]](10, 20, 30)) -ContentType 'application/zip')
            $File   = Join-Path -Path $TestDrive -ChildPath 'download\repo.zip'
            $Result = Invoke-GitHubRequest -Path '/repos/o/r/zipball' -OutFile $File
            $Result | Should -BeOfType [System.IO.FileInfo]
            $Result.FullName | Should -Be $File
            [System.BitConverter]::ToString([System.IO.File]::ReadAllBytes($File)) | Should -Be '0A-14-1E'
        }

        It "Returns one object per page with -Raw" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ id = 1 } -Headers @{ 'x-github-request-id' = 'R1' })
            $Result = Invoke-GitHubRequest -Path '/x' -Raw
            $Result.StatusCode              | Should -Be 200
            $Result.Content.id              | Should -Be 1
            $Result.Headers['x-github-request-id'] | Should -Be 'R1'
            $Result.Uri                     | Should -Be 'https://api.github.com/x'
        }

        It "Returns `$true for a 2xx & `$false for a 404 with -StatusCodeAsBoolean" -ForEach @(@{ Code = 204; Expected = $true }, @{ Code = 200; Expected = $true }, @{ Code = 404; Expected = $false }) {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode $Code -Body $(if ($Code -eq 404) { @{ message = 'Not Found' } }))
            $Result = Invoke-GitHubRequest -Path '/user/following/{username}' -PathParameters @{ username = 'x' } -StatusCodeAsBoolean
            $Result | Should -BeOfType [bool]
            $Result | Should -Be $Expected
        }

        It "Still throws other errors with -StatusCodeAsBoolean" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 401 -Body @{ message = 'Bad credentials' })
            { Invoke-GitHubRequest -Path '/user/following/x' -StatusCodeAsBoolean } | Should -Throw '*401*'
        }

    }

    Context "Last response" {

        It "Is empty before the first request" {
            Get-GitHubLastResponse | Should -BeNullOrEmpty
        }

        It "Records the status, uri, request id & rate limit" {
            $Reset = [System.DateTimeOffset]::UtcNow.ToUnixTimeSeconds() + 600
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ ok = 1 } -Headers @{
                'x-github-request-id' = 'ABCD:1'; 'x-ratelimit-limit' = '5000'; 'x-ratelimit-remaining' = '4990'; 'x-ratelimit-used' = '10'
                'x-ratelimit-reset' = "$Reset"; 'x-ratelimit-resource' = 'core' })
            Invoke-GitHubRequest -Path '/repos/o/r' | Out-Null
            $Last = Get-GitHubLastResponse
            $Last.StatusCode            | Should -Be 200
            $Last.Method                | Should -Be 'GET'
            $Last.Uri                   | Should -Be 'https://api.github.com/repos/o/r'
            $Last.RequestId             | Should -Be 'ABCD:1'
            $Last.RateLimit.Limit       | Should -Be 5000
            $Last.RateLimit.Remaining   | Should -Be 4990
            $Last.RateLimit.Used        | Should -Be 10
            $Last.RateLimit.Resource    | Should -Be 'core'
            $Last.RateLimit.Reset       | Should -BeOfType [datetime]
            $Last.RateLimit.Reset.Kind  | Should -Be 'Utc'
            ([System.DateTimeOffset]$Last.RateLimit.Reset).ToUnixTimeSeconds() | Should -Be $Reset
        }

        It "Records a failed request" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 404 -Body @{ message = 'Not Found' })
            try { Invoke-GitHubRequest -Path '/repos/o/missing' } catch { Write-Verbose 'expected' }
            (Get-GitHubLastResponse).StatusCode | Should -Be 404
        }

        It "Has the alias [ Get-GHLastResponse ]" {
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            (Get-GHLastResponse).StatusCode | Should -Be 200
        }

    }

}
