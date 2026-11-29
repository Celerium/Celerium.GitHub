<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Live.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Opt-in live tests against api.github.com

.DESCRIPTION
    These tests make REAL requests & CHANGE data in the account of the token. They are tagged
    'Live' & are excluded by default (Invoke-PesterTests.ps1 excludes the Live tag), CI never runs them.

    The tests need a token in the GITHUB_TOKEN environment variable, without it every test is skipped.
    The token needs permission to create & delete repositories (a classic token with the repo &
    delete_repo scopes, or a fine-grained token with Administration: write & Issues: write on all
    repositories). Use a throwaway account when you can

    What the tests do:

        1. Get the authenticated user & the rate limit
        2. Create a uniquely named PRIVATE temporary repository in the authenticated account
        3. Get it, update its description, list the repositories of the user
        4. Create an issue & read it back, paginate the issues (-AllResults)
        5. Delete the temporary repository in AfterAll (also when a test fails)

    Only the temporary repository created by the test run is deleted (the name is celerium-live-<guid>)

.PARAMETER ModuleName
    The name of the local module to import

    Default value: Celerium.GitHub

.PARAMETER Version
    The version of the local module to import

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.EXAMPLE
    $env:GITHUB_TOKEN = Read-Host -Prompt 'GitHub token'
    .\build\Invoke-PesterTests.ps1 -Version 2.0.0 -Path .\tests\Live -IncludeTag Live -ExcludeTag @()

    Runs the live tests

.INPUTS
    N/A

.OUTPUTS
    N/A

.LINK
    https://celerium.org

#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

#Region     [ Parameters ]

#Available in Discovery & Run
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

#EndRegion  [ Parameters ]

#Region     [ Prerequisites ]

    BeforeDiscovery{
        $PesterTestName = (Get-Item -Path $PSCommandPath).Name
        $HasToken       = [bool]$env:GITHUB_TOKEN
    }

    BeforeAll {

        $TestsPath = $PSScriptRoot
        while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
        . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

        $RepositoryName = "celerium-live-$([guid]::NewGuid().ToString('N').Substring(0, 12))"

        if ($env:GITHUB_TOKEN) {
            # The live tests need the token from the environment, the unit test helper clears it by default
            Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget -KeepEnvironment
        }

    }

    AfterAll {

        # The temporary repository is always deleted, even when a test failed (the name is unique to this run)
        if ($env:GITHUB_TOKEN) {
            try {
                $Login = (Get-GitHubUserAuthenticated -ErrorAction Stop).login
                $Leftover = Get-GitHubRepository -Owner $Login -Repo $RepositoryName -ErrorAction SilentlyContinue
                if ($Leftover) { Remove-GitHubRepository -Owner $Login -Repo $RepositoryName -Confirm:$false -ErrorAction Stop }
            }
            catch { Write-Warning "The temporary repository [ $RepositoryName ] could not be deleted, delete it by hand: $($_.Exception.Message)" }
        }

        Remove-TestModule -ModuleName $ModuleName

    }

#EndRegion  [ Prerequisites ]

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" -Tag 'Live' -Skip:(-not $HasToken) {

    Context 'Authentication & rate limit' {

        It 'Should validate the token' {
            $Result = Test-GitHubApiKey
            $Result.Success | Should -BeTrue -Because $Result.Message
        }

        It 'Should get the authenticated user' {
            (Get-GitHubUserAuthenticated).login | Should -Not -BeNullOrEmpty
        }

        It 'Should get the rate limit & record it from the last response' {
            (Get-GitHubRateLimit).resources.core.limit | Should -BeGreaterThan 0
            (Get-GitHubLastResponse).StatusCode | Should -Be 200
            (Get-GitHubLastResponse).RateLimit.Limit | Should -BeGreaterThan 0
        }

    }

    Context 'Temporary repository' {

        BeforeAll {
            $Owner = (Get-GitHubUserAuthenticated).login
        }

        It 'Should create a private repository' {
            $Repository = New-GitHubRepositoryForAuthenticatedUser -Name $RepositoryName -Description 'Celerium.GitHub live test' -Private -AutoInit -Confirm:$false -ErrorAction Stop
            $Repository.name | Should -Be $RepositoryName
            $Repository.private | Should -BeTrue
        }

        It 'Should get the repository' {
            $Repository = Get-GitHubRepository -Owner $Owner -Repo $RepositoryName -ErrorAction Stop
            $Repository.full_name | Should -Be "$Owner/$RepositoryName"
        }

        It 'Should update the description with typed parameters' {
            $Repository = Set-GitHubRepository -Owner $Owner -Repo $RepositoryName -Description 'Updated by the live test' -Confirm:$false -ErrorAction Stop
            $Repository.description | Should -Be 'Updated by the live test'
        }

        It 'Should update the description with -Body' {
            $Repository = Set-GitHubRepository -Owner $Owner -Repo $RepositoryName -Body @{ description = 'Updated with -Body' } -Confirm:$false -ErrorAction Stop
            $Repository.description | Should -Be 'Updated with -Body'
        }

        It 'Should list the repositories of the user with -AllResults' {
            $Names = @(Get-GitHubRepositoryForAuthenticatedUser -AllResults -PerPage 100 -ErrorAction Stop | ForEach-Object { $_.name })
            $Names | Should -Contain $RepositoryName
        }

        It 'Should create an issue & read it back' {
            $Issue = New-GitHubIssue -Owner $Owner -Repo $RepositoryName -Title 'Live test issue' -BodyText 'Created by the live test' -Confirm:$false -ErrorAction Stop
            $Issue.number | Should -BeGreaterThan 0

            $Read = Get-GitHubIssue -Owner $Owner -Repo $RepositoryName -IssueNumber $Issue.number -ErrorAction Stop
            $Read.title | Should -Be 'Live test issue'
        }

        It 'Should paginate issues one item per page' {
            $null = New-GitHubIssue -Owner $Owner -Repo $RepositoryName -Title 'Second live test issue' -Confirm:$false -ErrorAction Stop

            # The issue list of a new repository is eventually consistent, new issues can take several
            # seconds to appear even though they can already be read by number, so the list is polled
            $Deadline = (Get-Date).AddSeconds(90)
            do {
                $Issues = @(Get-GitHubIssueForRepo -Owner $Owner -Repo $RepositoryName -State all -PerPage 1 -AllResults -ErrorAction Stop)
                if ($Issues.Count -ge 2) { break }
                Start-Sleep -Seconds 5
            } while ((Get-Date) -lt $Deadline)

            $Issues.Count | Should -BeGreaterOrEqual 2
            # One item per page means the result was assembled from several pages
            (Get-GitHubLastResponse).Uri | Should -Match 'page='
        }

        It 'Should return an error record with the status code for a missing repository' {
            $Failure = $null
            try     { Get-GitHubRepository -Owner $Owner -Repo "$RepositoryName-missing" -ErrorAction Stop }
            catch   { $Failure = $_ }

            $Failure | Should -Not -BeNullOrEmpty
            $Failure.FullyQualifiedErrorId | Should -Match 'GitHubApi\.404'
            $Failure.TargetObject.StatusCode | Should -Be 404
        }

        It 'Should return false for a yes/no endpoint that answers 404' {
            Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser -Owner $Owner -Repo $RepositoryName -ErrorAction Stop | Should -BeFalse
        }

    }

}
