<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: PSScriptAnalyzer.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for PSScriptAnalyzer rules against the module files

.DESCRIPTION
    Pester tests that run PSScriptAnalyzer once against the source module folder (also for the built target, see below) with the settings of
    build\PSScriptAnalyzerSettings.psd1 & verify that there are no errors & no warnings.

    The module has ~1,300 files, the tests are aggregated by rule so that the failure message
    lists every finding (rule, file, & line) instead of creating thousands of tests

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
    Invoke-Pester -Path .\PSScriptAnalyzer.Tests.ps1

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
    }

    BeforeAll {

        $TestsPath = $PSScriptRoot
        while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
        . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

        # The source files are always analyzed. ModuleBuilder removes the SuppressMessage attributes (they are valid in the
        # source files) so analyzing the single built psm1 would report false positives
        $ModulePath     = Get-TestModulePath -ModuleName $ModuleName -Version $Version -BuildTarget 'notBuilt'
        $SettingsPath   = Join-Path -Path (Join-Path -Path (Get-TestRootPath) -ChildPath 'build') -ChildPath 'PSScriptAnalyzerSettings.psd1'

        $AnalyzerParams = @{
            Path        = $ModulePath
            Recurse     = $true
            Settings    = $SettingsPath
        }
        # PSScriptAnalyzer analyzes files in parallel & on Windows PowerShell its engine intermittently throws
        # 'Collection was modified; enumeration operation may not execute' (a race inside the analyzer, not a finding)
        # Only that exception is retried, every other error & every finding still fails the tests
        $Attempt = 0
        while ($true) {
            $Attempt++
            try {
                $AnalyzerResults = @(Invoke-ScriptAnalyzer @AnalyzerParams -ErrorAction Stop)
                break
            }
            catch {
                $IsAnalyzerRace = "$($_.Exception.Message)" -match 'Collection was modified'
                if (-not $IsAnalyzerRace -or $Attempt -ge 3) { throw }
                Write-Warning "Invoke-ScriptAnalyzer hit its internal collection race, retrying [ $Attempt/3 ]"
            }
        }

        function Format-Finding {
            param ([object[]]$Finding)
            $Lines = @($Finding | Sort-Object -Property RuleName, ScriptName, Line | Select-Object -First 40 | ForEach-Object { "$($_.RuleName) $($_.ScriptName):$($_.Line) $($_.Message)" })
            return "`n" + ($Lines -join "`n") + $(if (@($Finding).Count -gt 40) { "`n... and $(@($Finding).Count - 40) more" })
        }

    }

#EndRegion  [ Prerequisites ]

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" -Tag 'Quality' {

    Context "[ $ModuleName ] module PSScriptAnalyzer tests" {

        It 'Should have a settings file' {
            $SettingsPath | Should -Exist
        }

        It 'Should have been analyzed' {
            @(Get-ChildItem -Path $ModulePath -Include *.ps1, *.psm1 -Recurse -File).Count | Should -BeGreaterThan 0
        }

        It 'Should have no errors' {
            $Findings = @($AnalyzerResults | Where-Object { $_.Severity -eq 'Error' })
            $Findings.Count | Should -Be 0 -Because (Format-Finding $Findings)
        }

        It 'Should have no warnings' {
            $Findings = @($AnalyzerResults | Where-Object { $_.Severity -eq 'Warning' })
            $Findings.Count | Should -Be 0 -Because (Format-Finding $Findings)
        }

    }

}
