<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Add-GitHubApiKey.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Add-GitHubApiKey, Get-GitHubApiKey, Remove-GitHubApiKey & Test-GitHubApiKey functions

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
}

Describe "Testing the API key functions with [ $PesterTestName ]" -Tag @('ApiKeys') {

    BeforeEach {
        Reset-TestModuleState -ModuleName $ModuleName
        Mock -ModuleName $ModuleName Wait-GitHubRetry { }
        Mock -ModuleName $ModuleName Send-GitHubHttpRequest -MockWith (Get-TestHttpMockScript)

    }

    AfterEach {
        [Environment]::SetEnvironmentVariable('GITHUB_TOKEN', $null)
        [Environment]::SetEnvironmentVariable('GH_TOKEN', $null)
    }

    Context "[ Add-GitHubApiKey ] testing function" {

        It "Has the alias [ Get-GHAddApiKey ]" {
            (Get-Alias -Name Get-GHAddApiKey).ResolvedCommand.Name | Should -Be 'Add-GitHubApiKey'
        }

        It "Stores a plain text key as a SecureString" {
            Add-GitHubApiKey -ApiKey 'ghp_abc123'
            $Key = Get-GitHubApiKey
            $Key | Should -BeOfType [securestring]
            Get-GitHubApiKey -AsPlainText | Should -Be 'ghp_abc123'
        }

        It "Accepts a key from the pipeline" {
            'ghp_pipeline' | Add-GitHubApiKey
            Get-GitHubApiKey -AsPlainText | Should -Be 'ghp_pipeline'
        }

        It "Accepts a SecureString" {
            $Secure = ConvertTo-SecureString -String 'ghp_secure' -AsPlainText -Force
            Add-GitHubApiKey -ApiKeySecureString $Secure
            Get-GitHubApiKey -AsPlainText | Should -Be 'ghp_secure'
        }

        It "Prompts for the key when none is given" {
            Mock -ModuleName $ModuleName Read-Host { ConvertTo-SecureString -String 'ghp_prompted' -AsPlainText -Force }
            Add-GitHubApiKey
            Get-GitHubApiKey -AsPlainText | Should -Be 'ghp_prompted'
            Should -Invoke -ModuleName $ModuleName Read-Host -Times 1 -Exactly
        }

        It "Replaces an existing key" {
            Add-GitHubApiKey -ApiKey 'first'
            Add-GitHubApiKey -ApiKey 'second'
            Get-GitHubApiKey -AsPlainText | Should -Be 'second'
        }

        It "Does not return the key as output" {
            Add-GitHubApiKey -ApiKey 'ghp_abc123' | Should -BeNullOrEmpty
        }

        It "Rejects an empty SecureString" {
            { Add-GitHubApiKey -ApiKeySecureString (New-Object -TypeName System.Security.SecureString) -ErrorAction Stop } | Should -Throw
        }

    }

    Context "[ Get-GitHubApiKey ] testing function" {

        It "Has the alias [ Get-GHApiKey ]" {
            (Get-Alias -Name Get-GHApiKey).ResolvedCommand.Name | Should -Be 'Get-GitHubApiKey'
        }

        It "Warns & returns nothing when no key is stored" {
            Get-GitHubApiKey -WarningVariable KeyWarning -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            "$KeyWarning" | Should -Match 'not set'
        }

        It "Returns the key as plain text only with -AsPlainText" {
            Add-GitHubApiKey -ApiKey 'ghp_abc123'
            (Get-GitHubApiKey) -is [string] | Should -BeFalse
            (Get-GitHubApiKey -AsPlainText) -is [string] | Should -BeTrue
        }

        It "Does not return tokens from environment variables" {
            [Environment]::SetEnvironmentVariable('GITHUB_TOKEN', 'env-token')
            Get-GitHubApiKey -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

    }

    Context "[ Remove-GitHubApiKey ] testing function" {

        It "Has the alias [ Get-GHRemoveApiKey ]" {
            (Get-Alias -Name Get-GHRemoveApiKey).ResolvedCommand.Name | Should -Be 'Remove-GitHubApiKey'
        }

        It "Removes the key" {
            Add-GitHubApiKey -ApiKey 'ghp_abc123'
            Remove-GitHubApiKey -Confirm:$false
            Get-GitHubApiKey -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Does not remove the key with -WhatIf" {
            Add-GitHubApiKey -ApiKey 'ghp_abc123'
            Remove-GitHubApiKey -WhatIf
            Get-GitHubApiKey -AsPlainText | Should -Be 'ghp_abc123'
        }

        It "Warns when there is no key" {
            Remove-GitHubApiKey -WarningVariable RemoveWarning -WarningAction SilentlyContinue
            "$RemoveWarning" | Should -Match 'not set'
        }

        It "Requests are anonymous after the key is removed" {
            Add-GitHubApiKey -ApiKey 'ghp_abc123'
            Remove-GitHubApiKey -Confirm:$false
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ ok = 1 })
            Invoke-GitHubRequest -Path '/zen' | Out-Null
            (Get-TestHttpCall -ModuleName $ModuleName)[0].Headers.ContainsKey('Authorization') | Should -BeFalse
        }

    }

    Context "[ Test-GitHubApiKey ] testing function" {

        It "Has the alias [ Get-GHTestApiKey ]" {
            (Get-Alias -Name Get-GHTestApiKey).ResolvedCommand.Name | Should -Be 'Test-GitHubApiKey'
        }

        It "Returns the login, scopes & rate limit of a valid token" {
            Add-GitHubApiKey -ApiKey 'ghp_valid'
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ login = 'octocat'; id = 1 } -Headers @{
                    'x-oauth-scopes' = 'repo, read:org, workflow'; 'x-ratelimit-limit' = '5000'; 'x-ratelimit-remaining' = '4999' })
            $Result = Test-GitHubApiKey
            $Result.Success         | Should -BeTrue
            $Result.StatusCode      | Should -Be 200
            $Result.Login           | Should -Be 'octocat'
            $Result.Scopes          | Should -Be @('repo', 'read:org', 'workflow')
            $Result.RateLimit.Limit | Should -Be 5000
            $Result.TokenSource     | Should -Be 'Stored'
            $Call = (Get-TestHttpCall -ModuleName $ModuleName)[0]
            $Call.Method | Should -Be 'GET'
            $Call.Uri    | Should -Be 'https://api.github.com/user'
            $Call.Headers['Authorization'] | Should -Be 'Bearer ghp_valid'
        }

        It "Returns a failure object instead of throwing for an invalid token" {
            Add-GitHubApiKey -ApiKey 'ghp_bad'
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -StatusCode 401 -Body @{ message = 'Bad credentials' })
            $Result = Test-GitHubApiKey
            $Result.Success     | Should -BeFalse
            $Result.StatusCode  | Should -Be 401
            $Result.Login       | Should -BeNullOrEmpty
            $Result.Message     | Should -Match 'Bad credentials'
        }

        It "Returns a failure object for a transport failure" {
            Set-TestHttpQueue -ModuleName $ModuleName -Response 'a', 'b', 'c', 'd'
            $Result = Test-GitHubApiKey
            $Result.Success | Should -BeFalse
            $Result.StatusCode | Should -BeNullOrEmpty
        }

        It "Reports the environment variable as the token source" {
            [Environment]::SetEnvironmentVariable('GH_TOKEN', 'env-token')
            Set-TestHttpQueue -ModuleName $ModuleName -Response (New-TestHttpResponse -Body @{ login = 'octocat' })
            (Test-GitHubApiKey).TokenSource | Should -Be 'GH_TOKEN'
        }

    }

}
