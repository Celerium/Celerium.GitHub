<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Compare-GitHubSpec.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for build\Compare-GitHubSpec.ps1

.DESCRIPTION
    Pester tests for the spec vs documentation comparison. The tests never use the network:
    the documentation cache (page list & pages) is written to TestDrive & the script runs with
    -OfflineOnly in a child pwsh process (the script needs PowerShell 7+)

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
    Invoke-Pester -Path .\Compare-GitHubSpec.Tests.ps1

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
        $HasPwsh = [bool](Get-Command -Name pwsh -ErrorAction SilentlyContinue)
    }

    BeforeAll {

        $TestsPath = $PSScriptRoot
        while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
        . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

        $CompareScript  = Join-Path -Path (Join-Path -Path (Get-TestRootPath) -ChildPath 'build') -ChildPath 'Compare-GitHubSpec.ps1'
        $PwshPath       = (Get-Command -Name pwsh -ErrorAction SilentlyContinue).Source

        # Spec: 3 operations. Documentation: 2 of them (one with a different placeholder name) & 1 that the spec does not have
        $SpecPath = Join-Path -Path $TestDrive -ChildPath 'spec.json'
        $Spec = @{
            openapi = '3.0.3'
            info    = @{ title = 'x'; version = '1.0.0' }
            paths   = @{
                '/repos/{owner}/{repo}'  = @{ get = @{ operationId = 'repos/get'; 'x-github' = @{ category = 'repos'; subcategory = 'repos' } }; delete = @{ operationId = 'repos/delete'; 'x-github' = @{ category = 'repos'; subcategory = 'repos' } } }
                '/orgs/{org}/things'     = @{ get = @{ operationId = 'orgs/list-things'; deprecated = $true; 'x-github' = @{ category = 'orgs'; subcategory = 'things' } } }
            }
        }
        [System.IO.File]::WriteAllText($SpecPath, ($Spec | ConvertTo-Json -Depth 10))

        $Cache = Join-Path -Path $TestDrive -ChildPath 'cache'
        New-Item -Path (Join-Path -Path $Cache -ChildPath 'docs') -ItemType Directory -Force | Out-Null
        [System.IO.File]::WriteAllText((Join-Path -Path $Cache -ChildPath 'pagelist.txt'), "/en`n/en/rest/repos/repos`n/en/rest/guides/some-guide`n/en/rest/authentication/auth`n/en/get-started/x`n")
        [System.IO.File]::WriteAllText((Join-Path -Path (Join-Path -Path $Cache -ChildPath 'docs') -ChildPath 'en__rest__repos__repos.md'), ("# Repos`n`nX-GitHub-Api-Version: 2026-03-10`n`n``````n`nGET /repos/{owner}/{name}`n``````n`n``````n`nPOST /repos/{owner}/{repo}/extra`n``````n"))

        $Output = Join-Path -Path $TestDrive -ChildPath 'out'
        New-Item -Path $Output -ItemType Directory -Force | Out-Null

        $Command = "& '$CompareScript' -SpecPath '$SpecPath' -CachePath '$Cache' -OutputPath '$Output' -OfflineOnly | ConvertTo-Json -Compress"
        $Run         = Invoke-TestChildProcess -FilePath $PwshPath -ArgumentList '-NoProfile', '-Command', $Command
        $RunOutput   = $Run.Output
        $RunExitCode = $Run.ExitCode
        $Result = @($RunOutput | Where-Object { $_.StartsWith('{') }) | Select-Object -Last 1 | ConvertFrom-Json

    }

#EndRegion  [ Prerequisites ]

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" -Tag 'Build' -Skip:(-not $HasPwsh) {

    Context 'Compare-GitHubSpec.ps1 (offline, cached pages)' {

        It 'Should run' {
            $RunExitCode | Should -Be 0 -Because ($RunOutput | Out-String)
            $Result | Should -Not -BeNullOrEmpty
        }

        It 'Should only crawl endpoint pages' {
            $Result.DocsPagesCrawled | Should -Be 1
        }

        It 'Should count the operations' {
            $Result.SpecOperations | Should -Be 3
            $Result.DocsOperations | Should -Be 2
        }

        It 'Should ignore the names of placeholders when matching' {
            $Result.Matched | Should -Be 1
        }

        It 'Should find spec only operations' {
            $Result.SpecOnly | Should -Be 2
        }

        It 'Should find documentation only operations' {
            $Result.DocsOnly | Should -Be 1
        }

        It 'Should record the documentation API version' {
            $Result.DocsApiVersion | Should -Be '2026-03-10'
        }

        It 'Should write the CSV with the documented columns' {
            $Csv = @(Import-Csv -Path (Join-Path -Path $Output -ChildPath 'DocumentationEndpoints.csv'))
            $Csv.Count | Should -Be 2
            ($Csv[0].PSObject.Properties.Name -join ',') | Should -Be 'Method,Path,DocsPage,DocsApiVersion'
        }

        It 'Should write the discrepancy report' {
            $Report = Get-Content -Path (Join-Path -Path $Output -ChildPath 'EndpointDiscrepancies.md') -Raw
            $Report | Should -Match 'Spec only \(2\)'
            $Report | Should -Match 'Documentation only \(1\)'
            $Report | Should -Match '/repos/\{owner\}/\{repo\}/extra'
            $Report | Should -Match 'orgs/list-things'
        }

    }

}
