<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Invoke-GitHubRequest.Behavior.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for Invoke-GitHubRequest pagination, redirects, rate limits, retries & errors

.DESCRIPTION
    Send-GitHubHttpRequest & Wait-GitHubRetry are mocked, no network calls are made & no real waiting happens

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

    $ErrorCases = @(
        @{ Code = 401; Category = 'AuthenticationError' }
        @{ Code = 403; Category = 'PermissionDenied' }
        @{ Code = 404; Category = 'ObjectNotFound' }
        @{ Code = 409; Category = 'ResourceExists' }
        @{ Code = 422; Category = 'InvalidData' }
    )

    $NoRetryWrites = @(
        @{ Method = 'POST'; Code = 502 }
        @{ Method = 'PUT'; Code = 503 }
        @{ Method = 'PATCH'; Code = 500 }
        @{ Method = 'DELETE'; Code = 504 }
    )

    $RetryCodes = @(
        @{ Code = 500 }, @{ Code = 502 }, @{ Code = 503 }, @{ Code = 504 }
    )

    $RedirectCodes = @(
        @{ Code = 301 }, @{ Code = 302 }, @{ Code = 307 }, @{ Code = 308 }
    )
}

Describe "Testing Invoke-GitHubRequest pagination, redirects, rate limits & errors with [ $PesterTestName ]" -Tag @('ApiCalls', 'Invoke') {

    BeforeEach {
        Reset-TestModuleState -ModuleName $ModuleName
        Mock -ModuleName $ModuleName Wait-GitHubRetry { }
        Mock -ModuleName $ModuleName Send-GitHubHttpRequest -MockWith (Get-TestHttpMockScript)

        Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ ok = $true })
    }

    AfterEach {
        [Environment]::SetEnvironmentVariable('GITHUB_TOKEN', $null)
        [Environment]::SetEnvironmentVariable('GH_TOKEN', $null)
    }

    Context "Pagination" {

        It "Follows Link rel=next across 3 pages of arrays with -AllResults" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -Body @(@{ n = 1 }, @{ n = 2 }) -Headers @{ Link = '<https://api.github.com/items?per_page=2&page=2>; rel="next", <https://api.github.com/items?per_page=2&page=3>; rel="last"' }),
                (New-TestHttpResponse -Body @(@{ n = 3 }, @{ n = 4 }) -Headers @{ link = '<https://api.github.com/items?per_page=2&page=3>; rel="next", <https://api.github.com/items?per_page=2&page=1>; rel="prev"' }),
                (New-TestHttpResponse -Body @(@{ n = 5 }) -Headers @{ link = '<https://api.github.com/items?per_page=2&page=2>; rel="prev"' })
            )
            $Result = @(Invoke-GitHubRequest -Path '/items' -Query @{ per_page = 2 } -AllResults)
            $Result.Count | Should -Be 5
            ($Result | ForEach-Object { $_.n }) -join ',' | Should -Be '1,2,3,4,5'
            $Calls = Get-TestHttpCall -ModuleName $ModuleName
            $Calls.Count    | Should -Be 3
            $Calls[0].Uri   | Should -Be 'https://api.github.com/items?per_page=2'
            $Calls[1].Uri   | Should -Be 'https://api.github.com/items?per_page=2&page=2'
            $Calls[2].Uri   | Should -Be 'https://api.github.com/items?per_page=2&page=3'
        }

        It "Streams the -PaginationProperty items of wrapped responses across 3 pages" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -Body @{ total_count = 5; workflow_runs = @(@{ id = 1 }, @{ id = 2 }) } -Headers @{ Link = '<https://api.github.com/runs?page=2>; rel="next"' }),
                (New-TestHttpResponse -Body @{ total_count = 5; workflow_runs = @(@{ id = 3 }, @{ id = 4 }) } -Headers @{ Link = '<https://api.github.com/runs?page=3>; rel="next"' }),
                (New-TestHttpResponse -Body @{ total_count = 5; workflow_runs = @(@{ id = 5 }) })
            )
            $Result = @(Invoke-GitHubRequest -Path '/runs' -AllResults -PaginationProperty 'workflow_runs')
            $Result.Count | Should -Be 5
            ($Result | ForEach-Object { $_.id }) -join ',' | Should -Be '1,2,3,4,5'
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 3
        }

        It "Falls back to the only array property of a wrapped response" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -Body @{ total_count = 3; items = @(@{ id = 1 }, @{ id = 2 }) } -Headers @{ Link = '<https://api.github.com/search?page=2>; rel="next"' }),
                (New-TestHttpResponse -Body @{ total_count = 3; items = @(@{ id = 3 }) })
            )
            $Result = @(Invoke-GitHubRequest -Path '/search' -AllResults)
            ($Result | ForEach-Object { $_.id }) -join ',' | Should -Be '1,2,3'
        }

        It "Returns the page object when a wrapped response has no single array property" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ total_count = 0; a = @(1); b = @(2) })
            $Result = @(Invoke-GitHubRequest -Path '/search' -AllResults)
            $Result.Count | Should -Be 1
            $Result[0].total_count | Should -Be 0
        }

        It "Streams an empty wrapped list as nothing" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ total_count = 0; items = @() })
            @(Invoke-GitHubRequest -Path '/search' -AllResults -PaginationProperty 'items').Count | Should -Be 0
        }

        It "Does not follow the next link without -AllResults" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @(@{ n = 1 }, @{ n = 2 }) -Headers @{ Link = '<https://api.github.com/items?page=2>; rel="next"' })
            @(Invoke-GitHubRequest -Path '/items').Count | Should -Be 2
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
        }

        It "Returns a wrapped response unchanged without -AllResults" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ total_count = 2; items = @(@{ id = 1 }, @{ id = 2 }) })
            $Result = @(Invoke-GitHubRequest -Path '/search' -PaginationProperty 'items')
            $Result.Count | Should -Be 1
            $Result[0].total_count | Should -Be 2
            @($Result[0].items).Count | Should -Be 2
        }

        It "Stops when the next link is on a different host" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -Body @(@{ n = 1 }) -Headers @{ Link = '<https://evil.example.com/items?page=2>; rel="next"' }),
                (New-TestHttpResponse -Body @(@{ n = 2 }))
            )
            $Result = @(Invoke-GitHubRequest -Path '/items' -AllResults -WarningVariable PagingWarning -WarningAction SilentlyContinue)
            $Result.Count | Should -Be 1
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
            "$PagingWarning" | Should -Match 'evil\.example\.com'
        }

        It "Stops when the next link is not https" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @(@{ n = 1 }) -Headers @{ Link = '<http://api.github.com/items?page=2>; rel="next"' })
            @(Invoke-GitHubRequest -Path '/items' -AllResults -WarningAction SilentlyContinue).Count | Should -Be 1
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
        }

        It "Sends follow up pages as GET requests without a body & keeps the token" {
            Add-GitHubApiKey -ApiKey 'tok'
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -Body @(@{ n = 1 }) -Headers @{ Link = '<https://api.github.com/x?page=2>; rel="next"' }),
                (New-TestHttpResponse -Body @(@{ n = 2 }))
            )
            Invoke-GitHubRequest -Path '/x' -AllResults | Out-Null
            $Second = (Get-TestHttpCall -ModuleName $ModuleName)[1]
            $Second.Method  | Should -Be 'GET'
            $Second.Body    | Should -BeNullOrEmpty
            $Second.Headers['Authorization'] | Should -Be 'Bearer tok'
        }

        It "Returns one raw object per page with -AllResults -Raw" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -Body @(@{ n = 1 }) -Headers @{ Link = '<https://api.github.com/x?page=2>; rel="next"' }),
                (New-TestHttpResponse -Body @(@{ n = 2 }))
            )
            $Result = @(Invoke-GitHubRequest -Path '/x' -AllResults -Raw)
            $Result.Count | Should -Be 2
            $Result[1].Uri | Should -Be 'https://api.github.com/x?page=2'
            $Result[1].Content[0].n | Should -Be 2
        }

    }

    Context "Redirects" {

        It "Follows a [ <Code> ] redirect for a GET & keeps the token on the same host" -ForEach $RedirectCodes {
            Add-GitHubApiKey -ApiKey 'tok'
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode $Code -Headers @{ Location = 'https://api.github.com/repositories/1' }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            $Result = Invoke-GitHubRequest -Path '/repos/o/old-name'
            $Result.id | Should -Be 1
            $Calls = Get-TestHttpCall -ModuleName $ModuleName
            $Calls.Count | Should -Be 2
            $Calls[1].Uri | Should -Be 'https://api.github.com/repositories/1'
            $Calls[1].Headers['Authorization'] | Should -Be 'Bearer tok'
        }

        It "Drops the Authorization header when the redirect goes to another host" {
            Add-GitHubApiKey -ApiKey 'tok'
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode 302 -Headers @{ Location = 'https://pipelines.actions.githubusercontent.com/signed?sig=abc' }),
                (New-TestHttpResponse -Body ([byte[]](1, 2, 3)) -ContentType 'application/zip')
            )
            $Result = Invoke-GitHubRequest -Path '/repos/o/r/actions/artifacts/1/zip'
            $Result.Length | Should -Be 3
            $Calls = Get-TestHttpCall -ModuleName $ModuleName
            $Calls[0].Headers['Authorization'] | Should -Be 'Bearer tok'
            $Calls[1].Uri | Should -Be 'https://pipelines.actions.githubusercontent.com/signed?sig=abc'
            $Calls[1].Headers.ContainsKey('Authorization') | Should -BeFalse
        }

        It "Resolves a relative Location header" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode 301 -Headers @{ Location = '/repositories/9' }),
                (New-TestHttpResponse -Body @{ id = 9 })
            )
            Invoke-GitHubRequest -Path '/repos/o/old' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[1].Uri | Should -Be 'https://api.github.com/repositories/9'
        }

        It "Changes a POST to a GET without a body on a 303" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode 303 -Headers @{ Location = 'https://api.github.com/done' }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            Invoke-GitHubRequest -Method POST -Path '/x' -Body @{ a = 1 } | Out-Null
            $Calls = Get-TestHttpCall -ModuleName $ModuleName
            $Calls[1].Method | Should -Be 'GET'
            $Calls[1].Body | Should -BeNullOrEmpty
        }

        It "Changes a POST to a GET without a body on a 301 or 302" -ForEach @(@{ Code = 301 }, @{ Code = 302 }) {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode $Code -Headers @{ Location = 'https://api.github.com/moved' }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            Invoke-GitHubRequest -Method POST -Path '/x' -Body @{ a = 1 } | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[1].Method | Should -Be 'GET'
        }

        It "Keeps the method & body on a 307 or 308" -ForEach @(@{ Code = 307 }, @{ Code = 308 }) {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode $Code -Headers @{ Location = 'https://api.github.com/moved' }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            Invoke-GitHubRequest -Method PUT -Path '/x' -Body @{ a = 1 } | Out-Null
            $Calls = Get-TestHttpCall -ModuleName $ModuleName
            $Calls[1].Method | Should -Be 'PUT'
            [System.Text.Encoding]::UTF8.GetString($Calls[1].Body) | Should -Be '{"a":1}'
        }

        It "Throws after more than 5 redirects" {
            $Redirect = New-TestHttpResponse -StatusCode 302 -Headers @{ Location = 'https://api.github.com/loop' }
            Set-TestHttpQueue -ModuleName $ModuleName -Response ((1..10) | ForEach-Object { $Redirect })
            { Invoke-GitHubRequest -Path '/loop' } | Should -Throw '*redirects*'
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 6
        }

        It "Refuses a redirect to http" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 302 -Headers @{ Location = 'http://api.github.com/insecure' })
            { Invoke-GitHubRequest -Path '/x' } | Should -Throw '*not https*'
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
        }

    }

    Context "Rate limits" {

        It "Waits until the primary rate limit resets & retries" {
            $Reset = [System.DateTimeOffset]::UtcNow.ToUnixTimeSeconds() + 10
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode 403 -Body @{ message = 'API rate limit exceeded for user.' } -Headers @{ 'x-ratelimit-remaining' = '0'; 'x-ratelimit-reset' = "$Reset" }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            $Result = Invoke-GitHubRequest -Path '/x'
            $Result.id | Should -Be 1
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 2
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 1 -Exactly -ParameterFilter { $Seconds -ge 10 -and $Seconds -le 13 }
        }

        It "Also waits for a primary limit returned as 429" {
            $Reset = [System.DateTimeOffset]::UtcNow.ToUnixTimeSeconds() + 5
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode 429 -Headers @{ 'x-ratelimit-remaining' = '0'; 'x-ratelimit-reset' = "$Reset" }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            Invoke-GitHubRequest -Path '/x' | Out-Null
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 1 -Exactly -ParameterFilter { $Seconds -ge 5 -and $Seconds -le 8 }
        }

        It "Throws LimitsExceeded with the reset time when the wait is over the cap" {
            $Reset = [System.DateTimeOffset]::UtcNow.ToUnixTimeSeconds() + 3600
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 403 -Body @{ message = 'API rate limit exceeded' } -Headers @{ 'x-ratelimit-remaining' = '0'; 'x-ratelimit-reset' = "$Reset" })
            $Err = $null
            try { Invoke-GitHubRequest -Path '/x' } catch { $Err = $_ }
            $Err | Should -Not -BeNullOrEmpty
            $Err.CategoryInfo.Category | Should -Be 'LimitsExceeded'
            $Err.FullyQualifiedErrorId | Should -Match '^GitHubApi\.403'
            $ResetText = [System.DateTimeOffset]::FromUnixTimeSeconds($Reset).UtcDateTime.ToString('yyyy-MM-dd HH:mm:ss')
            $Err.Exception.Message | Should -Match ([regex]::Escape($ResetText))
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 0 -Exactly
        }

        It "Uses the MaxRateLimitWaitSeconds setting as the cap" {
            Initialize-GitHubModuleSettings -MaxRateLimitWaitSeconds 5
            $Reset = [System.DateTimeOffset]::UtcNow.ToUnixTimeSeconds() + 30
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 403 -Body @{ message = 'rate limit' } -Headers @{ 'x-ratelimit-remaining' = '0'; 'x-ratelimit-reset' = "$Reset" })
            { Invoke-GitHubRequest -Path '/x' } | Should -Throw '*MaxRateLimitWaitSeconds*'
        }

        It "Waits for retry-after seconds on a secondary rate limit" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode 403 -Body @{ message = 'You have exceeded a secondary rate limit.' } -Headers @{ 'retry-after' = '7' }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            Invoke-GitHubRequest -Path '/x' | Out-Null
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 1 -Exactly -ParameterFilter { $Seconds -eq 7 }
        }

        It "Throws when retry-after is over the cap" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 429 -Headers @{ 'retry-after' = '9999' })
            $Err = $null
            try { Invoke-GitHubRequest -Path '/x' } catch { $Err = $_ }
            $Err.CategoryInfo.Category | Should -Be 'LimitsExceeded'
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 0 -Exactly
        }

        It "Waits 60 seconds for a secondary rate limit message without headers" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode 403 -Body @{ message = 'You have exceeded a secondary rate limit and have been temporarily blocked.' }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            Invoke-GitHubRequest -Path '/x' | Out-Null
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 1 -Exactly -ParameterFilter { $Seconds -eq 60 }
        }

        It "Waits 60 seconds for a 429 without headers" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode 429 -Body @{ message = 'Too many' }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            Invoke-GitHubRequest -Path '/x' | Out-Null
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 1 -Exactly -ParameterFilter { $Seconds -eq 60 }
        }

        It "Retries a write request after a 429 (the request was not processed)" -ForEach @(@{ Method = 'POST' }, @{ Method = 'PUT' }, @{ Method = 'PATCH' }, @{ Method = 'DELETE' }) {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode 429 -Headers @{ 'retry-after' = '3' }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            Invoke-GitHubRequest -Method $Method -Path '/x' -Body @{ a = 1 } | Out-Null
            $Calls = Get-TestHttpCall -ModuleName $ModuleName
            $Calls.Count | Should -Be 2
            $Calls[1].Method | Should -Be $Method
            [System.Text.Encoding]::UTF8.GetString($Calls[1].Body) | Should -Be '{"a":1}'
        }

        It "Throws a normal permission error for a 403 that is not a rate limit" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 403 -Body @{ message = 'Resource not accessible by personal access token' })
            $Err = $null
            try { Invoke-GitHubRequest -Path '/x' } catch { $Err = $_ }
            $Err.CategoryInfo.Category | Should -Be 'PermissionDenied'
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 0 -Exactly
        }

        It "Throws LimitsExceeded after MaxRetryCount rate limit retries" {
            Initialize-GitHubModuleSettings -MaxRetryCount 2
            $Limited = New-TestHttpResponse -StatusCode 429 -Headers @{ 'retry-after' = '1' }
            Set-TestHttpQueue -ModuleName $ModuleName -Response $Limited, $Limited, $Limited, $Limited
            $Err = $null
            try { Invoke-GitHubRequest -Path '/x' } catch { $Err = $_ }
            $Err.CategoryInfo.Category | Should -Be 'LimitsExceeded'
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 3
        }

        It "Records the rate limit headers of every response" {
            $Reset = [System.DateTimeOffset]::UtcNow.ToUnixTimeSeconds() + 2
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode 403 -Headers @{ 'x-ratelimit-remaining' = '0'; 'x-ratelimit-limit' = '60'; 'x-ratelimit-reset' = "$Reset" }),
                (New-TestHttpResponse -Body @{ id = 1 } -Headers @{ 'x-ratelimit-remaining' = '59'; 'x-ratelimit-limit' = '60' })
            )
            Invoke-GitHubRequest -Path '/x' | Out-Null
            (Get-GitHubLastResponse).RateLimit.Remaining | Should -Be 59
        }

    }

    Context "Retries" {

        It "Retries a GET after a [ <Code> ] & returns the next result" -ForEach $RetryCodes {
            Set-TestHttpQueue -ModuleName $ModuleName -Response @(
                (New-TestHttpResponse -StatusCode $Code -Body @{ message = 'Server Error' }),
                (New-TestHttpResponse -Body @{ id = 1 })
            )
            (Invoke-GitHubRequest -Path '/x').id | Should -Be 1
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 2
        }

        It "Retries a GET up to MaxRetryCount times with exponential backoff" {
            $Bad = New-TestHttpResponse -StatusCode 502 -Body @{ message = 'Bad Gateway' }
            Set-TestHttpQueue -ModuleName $ModuleName -Response $Bad, $Bad, $Bad, $Bad, $Bad, $Bad
            $Err = $null
            try { Invoke-GitHubRequest -Path '/x' } catch { $Err = $_ }
            $Err.FullyQualifiedErrorId | Should -Match '^GitHubApi\.502'
            $Err.CategoryInfo.Category | Should -Be 'ConnectionError'
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 4
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 3 -Exactly
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 1 -Exactly -ParameterFilter { $Seconds -eq 2 }
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 1 -Exactly -ParameterFilter { $Seconds -eq 4 }
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 1 -Exactly -ParameterFilter { $Seconds -eq 8 }
        }

        It "Honors a changed MaxRetryCount" {
            Initialize-GitHubModuleSettings -MaxRetryCount 1
            $Bad = New-TestHttpResponse -StatusCode 503
            Set-TestHttpQueue -ModuleName $ModuleName -Response $Bad, $Bad, $Bad
            { Invoke-GitHubRequest -Path '/x' } | Should -Throw
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 2
        }

        It "Does not retry a GET when MaxRetryCount is 0" {
            Initialize-GitHubModuleSettings -MaxRetryCount 0
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 502)
            { Invoke-GitHubRequest -Path '/x' } | Should -Throw
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
        }

        It "Does NOT retry a [ <Method> ] after a [ <Code> ] (it may have been processed)" -ForEach $NoRetryWrites {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode $Code -Body @{ message = 'Gateway' }), (New-TestHttpResponse -Body @{ id = 1 })
            $Err = $null
            try { Invoke-GitHubRequest -Method $Method -Path '/x' -Body @{ a = 1 } } catch { $Err = $_ }
            $Err.CategoryInfo.Category | Should -Be 'ConnectionError'
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
            Should -Invoke -ModuleName $ModuleName Wait-GitHubRetry -Times 0 -Exactly
        }

        It "Retries a GET after a transport failure" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response 'The request failed: connection reset', (New-TestHttpResponse -Body @{ id = 1 })
            (Invoke-GitHubRequest -Path '/x').id | Should -Be 1
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 2
        }

        It "Does not retry a POST after a transport failure" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response 'The request failed: connection reset', (New-TestHttpResponse -Body @{ id = 1 })
            $Err = $null
            try { Invoke-GitHubRequest -Method POST -Path '/x' -Body @{ a = 1 } } catch { $Err = $_ }
            $Err.FullyQualifiedErrorId | Should -Match '^GitHubApi\.TransportFailure'
            $Err.CategoryInfo.Category | Should -Be 'ConnectionError'
            $Err.Exception.Message | Should -Match 'connection reset'
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
        }

        It "Does not retry a 404" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 404 -Body @{ message = 'Not Found' })
            { Invoke-GitHubRequest -Path '/x' } | Should -Throw
            (Get-TestHttpCall -ModuleName $ModuleName).Count | Should -Be 1
        }

    }

    Context "Errors" {

        It "Throws a terminating error with category [ <Category> ] for a [ <Code> ]" -ForEach $ErrorCases {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode $Code -Body @{ message = 'Problem'; documentation_url = 'https://docs.github.com/rest' })
            $Err = $null
            try { Invoke-GitHubRequest -Path '/x' } catch { $Err = $_ }
            $Err.FullyQualifiedErrorId | Should -Match "^GitHubApi\.$Code"
            $Err.CategoryInfo.Category | Should -Be $Category
        }

        It "Formats the message" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 404 -Body @{ message = 'Not Found'; documentation_url = 'https://docs.github.com/rest/repos/repos#get-a-repository' })
            $Err = $null
            try { Invoke-GitHubRequest -Path '/repos/{owner}/{repo}' -PathParameters @{ owner = 'o'; repo = 'r' } } catch { $Err = $_ }
            $Err.Exception.Message | Should -Be 'GitHub API [404 Not Found] GET /repos/o/r: Not Found (https://docs.github.com/rest/repos/repos#get-a-repository)'
        }

        It "Fills the TargetObject" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 422 -Body @{ message = 'Validation Failed'; documentation_url = 'https://docs.github.com/x'; errors = @(@{ resource = 'Issue'; field = 'title'; code = 'missing_field' }) } -Headers @{ 'x-github-request-id' = 'RID-9' })
            $Err = $null
            try { Invoke-GitHubRequest -Method POST -Path '/repos/o/r/issues' -Body @{ body = 'x' } } catch { $Err = $_ }
            $Target = $Err.TargetObject
            $Target.StatusCode          | Should -Be 422
            $Target.Method              | Should -Be 'POST'
            $Target.Uri                 | Should -Be 'https://api.github.com/repos/o/r/issues'
            $Target.Message             | Should -Be 'Validation Failed'
            $Target.DocumentationUrl    | Should -Be 'https://docs.github.com/x'
            $Target.RequestId           | Should -Be 'RID-9'
            @($Target.Errors).Count     | Should -Be 1
            $Target.Errors[0].field     | Should -Be 'title'
            $Err.Exception.Message      | Should -Match 'resource=Issue field=title code=missing_field'
        }

        It "Includes the OperationId in the error message" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 404 -Body @{ message = 'Not Found' })
            $Err = $null
            try { Invoke-GitHubRequest -Path '/x' -OperationId 'repos/get' } catch { $Err = $_ }
            $Err.Exception.Message | Should -Match '\[repos/get\]'
        }

    }

}
