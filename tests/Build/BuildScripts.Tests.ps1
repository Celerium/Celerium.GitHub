<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: BuildScripts.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for the build tooling, the GitHub Actions workflows, & the built module

.DESCRIPTION
    Pester tests that validate (offline, no credentials):

        - build\Prerequisites.psd1 (the single source of pinned module versions)
        - build\Install-Prerequisites.ps1 -CheckOnly (exit codes & messages)
        - build\Test-NamingConvention.ps1 (rules, with fixture files)
        - build\Test-EndpointCoverage.ps1 (the repository CSV, manifest, & spec agree)
        - .github\workflows (pinned action versions, least privilege permissions, scripts that exist)
        - the built module (only when BuildTarget is built): single psm1, no spec shipped, manifest matches source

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
    Invoke-Pester -Path .\BuildScripts.Tests.ps1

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
        $HasPwsh        = [bool](Get-Command -Name pwsh -ErrorAction SilentlyContinue)
        $IsBuiltTarget  = $BuildTarget -eq 'built'
    }

    BeforeAll {

        $TestsPath = $PSScriptRoot
        while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
        . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

        $RootPath   = Get-TestRootPath
        $BuildPath  = Join-Path -Path $RootPath -ChildPath 'build'
        $PwshPath   = (Get-Command -Name pwsh -ErrorAction SilentlyContinue).Source

        # Windows PowerShell host for the child processes that call exit
        $HostPath   = (Get-Process -Id $PID).Path

    }

#EndRegion  [ Prerequisites ]

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" -Tag 'Build' {

    Context 'Prerequisites.psd1' {

        BeforeAll {
            $Prerequisites = Import-PowerShellDataFile -Path (Join-Path -Path $BuildPath -ChildPath 'Prerequisites.psd1')
        }

        It 'Should pin every module to an exact version' {
            $Prerequisites.Modules.Count | Should -BeGreaterOrEqual 4
            foreach ($Module in $Prerequisites.Modules) {
                $Module.Name | Should -Not -BeNullOrEmpty
                $Module.RequiredVersion | Should -Match '^\d+\.\d+\.\d+$' -Because "[ $($Module.Name) ] must have a RequiredVersion"
            }
        }

        It 'Should list the modules the build needs' {
            foreach ($Name in 'Pester', 'PSScriptAnalyzer', 'ModuleBuilder', 'Microsoft.PowerShell.PlatyPS') {
                $Prerequisites.Modules.Name | Should -Contain $Name
            }
        }

        It 'Should not use the obsolete platyPS module' {
            $Prerequisites.Modules.Name | Should -Not -Contain 'platyPS'
        }

    }

    Context 'Install-Prerequisites.ps1 -CheckOnly' {

        It 'Should exit 1 & name the module when a pinned version is missing' {
            $Fixture = Join-Path -Path $TestDrive -ChildPath 'Missing.psd1'
            Set-Content -Path $Fixture -Value "@{ Modules = @( @{ Name = 'Pester'; RequiredVersion = '0.0.1' } ) }"

            $Run = Invoke-TestChildProcess -FilePath $HostPath -ArgumentList '-NoProfile', '-File', (Join-Path -Path $BuildPath -ChildPath 'Install-Prerequisites.ps1'), '-CheckOnly', '-ManifestPath', $Fixture
            $Run.ExitCode | Should -Be 1 -Because $Run.Text
            $Run.Text | Should -Match 'Pester'
            $Run.Text | Should -Match '0\.0\.1'
        }

        It 'Should exit 1 for a module that is not defined' {
            $Run = Invoke-TestChildProcess -FilePath $HostPath -ArgumentList '-NoProfile', '-File', (Join-Path -Path $BuildPath -ChildPath 'Install-Prerequisites.ps1'), '-CheckOnly', '-Modules', 'NotDefined'
            $Run.ExitCode | Should -Be 1 -Because $Run.Text
        }

        It 'Should exit 0 when the pinned versions are installed' {
            $Run = Invoke-TestChildProcess -FilePath $HostPath -ArgumentList '-NoProfile', '-File', (Join-Path -Path $BuildPath -ChildPath 'Install-Prerequisites.ps1'), '-CheckOnly'
            if ($Run.ExitCode -ne 0) { Set-ItResult -Skipped -Because 'the pinned module versions are not installed on this machine' ; return }
            $Run.Text | Should -Match 'All \[ \d+ \] prerequisites are present'
        }

    }

    Context 'Test-NamingConvention.ps1' {

        BeforeAll {
            $NamingScript = Join-Path -Path $BuildPath -ChildPath 'Test-NamingConvention.ps1'

            $Good = Join-Path -Path $TestDrive -ChildPath 'good.ps1'
            Set-Content -Path $Good -Value @'
function Get-Thing {
    [CmdletBinding()]
    param ([string]$ItemName, [switch]$AllResults)
    $Script:StateValue = 1
    foreach ($Index in 1..2) { $env:SOME_VALUE = "$Index"; $_ }
    Get-ChildItem -Path $PSScriptRoot | Where-Object { $PSItem } | ForEach-Object { $true; $args; $Error }
}
'@
            $Bad = Join-Path -Path $TestDrive -ChildPath 'bad.ps1'
            Set-Content -Path $Bad -Value @'
function get-thing {
    param ([string]$item_name)
    $camelCase = 1
    foreach ($i in 1..2) { $i }
    gci . | ? { $_ }
}
function Sort-Thing { }
'@
        }

        It 'Should accept PascalCase variables, automatic variables, & full command names' {
            $Found = @(& $NamingScript -Path $Good -PassThru)
            $Found.Count | Should -Be 0 -Because (($Found | ForEach-Object { "$($_.Rule) $($_.Name)" }) -join '; ')
        }

        It 'Should report each kind of violation' {
            $Found = @(& $NamingScript -Path $Bad -PassThru)
            $Rules = $Found.Rule | Sort-Object -Unique
            $Rules | Should -Contain 'FunctionName'
            $Rules | Should -Contain 'FunctionVerb'
            $Rules | Should -Contain 'ParameterName'
            $Rules | Should -Contain 'VariableName'
            $Rules | Should -Contain 'AliasUsage'
            $Found.Name | Should -Contain 'camelCase'
            $Found.Name | Should -Contain 'i'
        }

        It 'Should exit 1 when there are violations' {
            $Run = Invoke-TestChildProcess -FilePath $HostPath -ArgumentList '-NoProfile', '-File', $NamingScript, '-Path', $Bad
            $Run.ExitCode | Should -Be 1 -Because $Run.Text
        }

        It 'Should exit 0 for clean files' {
            $Run = Invoke-TestChildProcess -FilePath $HostPath -ArgumentList '-NoProfile', '-File', $NamingScript, '-Path', $Good
            $Run.ExitCode | Should -Be 0 -Because $Run.Text
        }

    }

    Context 'Test-EndpointCoverage.ps1' -Skip:(-not $HasPwsh) {

        It 'Should find the CSV, the manifest, & the spec consistent' {
            $Run = Invoke-TestChildProcess -FilePath $PwshPath -ArgumentList '-NoProfile', '-File', (Join-Path -Path $BuildPath -ChildPath 'Test-EndpointCoverage.ps1')
            $Run.ExitCode | Should -Be 0 -Because $Run.Text
        }

    }

    Context 'GitHub Actions workflows' {

        BeforeAll {
            $WorkflowFiles  = @(Get-ChildItem -Path (Join-Path -Path $RootPath -ChildPath '.github/workflows') -Filter '*.yml' -File)
            $AllowedActions = @(
                'actions/checkout@v7', 'actions/upload-artifact@v7', 'actions/download-artifact@v8', 'github/codeql-action/upload-sarif@v4',
                'softprops/action-gh-release@v3', 'actions/configure-pages@v6', 'actions/upload-pages-artifact@v5', 'actions/deploy-pages@v5',
                'actions/cache@v6', 'actions/jekyll-build-pages@v1'
            )
        }

        It 'Should have the expected workflows' {
            foreach ($Name in 'ci.yml', 'docs.yml', 'release.yml', 'changelog.yml', 'powershell.yml', 'spec-check.yml') {
                $WorkflowFiles.Name | Should -Contain $Name
            }
        }

        It 'Should only use the pinned action versions' {
            $Bad = foreach ($File in $WorkflowFiles) {
                foreach ($Match in [regex]::Matches((Get-Content -Path $File.FullName -Raw), '(?m)^\s*-?\s*uses:\s*(?<Action>\S+)')) {
                    $Action = $Match.Groups['Action'].Value
                    if ($Action.StartsWith('./')) { continue }
                    if ($Action -notin $AllowedActions -and $Action -notmatch '^microsoft/psscriptanalyzer-action@[0-9a-f]{40}$') { "$($File.Name): $Action" }
                }
            }
            @($Bad) | Should -BeNullOrEmpty -Because "[ $(@($Bad) -join ', ') ] are not allowed"
        }

        It 'Should declare permissions in every workflow' {
            foreach ($File in $WorkflowFiles) {
                (Get-Content -Path $File.FullName -Raw) | Should -Match '(?m)^permissions:' -Because "[ $($File.Name) ] needs least privilege permissions"
            }
        }

        It 'Should use the 4 platform test matrix in ci.yml' {
            $Ci = Get-Content -Path (Join-Path -Path $RootPath -ChildPath '.github/workflows/ci.yml') -Raw
            $Ci | Should -Match 'windows-latest,\s*shell: powershell'
            $Ci | Should -Match 'windows-latest,\s*shell: pwsh'
            $Ci | Should -Match 'ubuntu-latest,\s*shell: pwsh'
            $Ci | Should -Match 'macos-latest,\s*shell: pwsh'
            $Ci | Should -Match 'shell: \$\{\{ matrix\.shell \}\}'
        }

        It 'Should only call build scripts that exist' {
            $Bad = foreach ($File in $WorkflowFiles) {
                foreach ($Match in [regex]::Matches((Get-Content -Path $File.FullName -Raw), '\./build/(?<Script>[\w.-]+\.ps1)')) {
                    if (-not (Test-Path -Path (Join-Path -Path $BuildPath -ChildPath $Match.Groups['Script'].Value))) { "$($File.Name): $($Match.Groups['Script'].Value)" }
                }
            }
            @($Bad) | Should -BeNullOrEmpty -Because "[ $(@($Bad) -join ', ') ] do not exist"
        }

        It 'Should not contain credentials' {
            foreach ($File in $WorkflowFiles) {
                (Get-Content -Path $File.FullName -Raw) | Should -Not -Match '(ghp_|github_pat_|gho_)[A-Za-z0-9_]{10,}'
            }
        }

    }

    Context 'Built module' -Skip:(-not $IsBuiltTarget) {

        BeforeAll {
            $BuiltPath = Get-TestModulePath -ModuleName $ModuleName -Version $Version -BuildTarget 'built'
        }

        It 'Should only contain the manifest & one psm1 file (no spec, no source folders)' {
            $Names = @(Get-ChildItem -Path $BuiltPath -Recurse -File | ForEach-Object { $_.Name })
            $Names | Should -Contain "$ModuleName.psd1"
            $Names | Should -Contain "$ModuleName.psm1"
            @($Names | Where-Object { $_ -like '*.json' }).Count | Should -Be 0 -Because 'the 14 MB OpenAPI spec is not shipped'
            @(Get-ChildItem -Path $BuiltPath -Recurse -Filter '*.ps1' -File).Count | Should -Be 0
        }

        It 'Should have the requested version' {
            (Import-PowerShellDataFile -Path (Join-Path -Path $BuiltPath -ChildPath "$ModuleName.psd1")).ModuleVersion | Should -Be $Version
        }

        It 'Should export the same commands as the source manifest' {
            $Source = Import-PowerShellDataFile -Path (Join-Path -Path (Get-TestModulePath -ModuleName $ModuleName -Version $Version -BuildTarget 'notBuilt') -ChildPath "$ModuleName.psd1")
            $Built  = Import-PowerShellDataFile -Path (Join-Path -Path $BuiltPath -ChildPath "$ModuleName.psd1")

            @($Built.FunctionsToExport).Count | Should -Be @($Source.FunctionsToExport).Count
            @($Built.AliasesToExport).Count | Should -Be @($Source.AliasesToExport).Count
            @($Built.FunctionsToExport | Where-Object { $_ -notin $Source.FunctionsToExport }).Count | Should -Be 0
        }

        It 'Should not have NestedModules' {
            $Built = Import-PowerShellDataFile -Path (Join-Path -Path $BuiltPath -ChildPath "$ModuleName.psd1")
            $Built.NestedModules | Should -BeNullOrEmpty
        }

    }

}
