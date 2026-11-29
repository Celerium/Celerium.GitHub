<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Celerium.GitHub.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Celerium.GitHub module manifest, import & export surface

.DESCRIPTION
    Pester tests for the Celerium.GitHub module manifest, the import behaviour (no network, no globals) &
    the exported commands & aliases. No network calls are made

.PARAMETER ModuleName
    The name of the local module to import

    Default value: Celerium.GitHub

.PARAMETER Version
    The version of the local module to import

    If the 'buildTarget' is set to 'built' this parameter is also used to find the built module

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.EXAMPLE
    $Container = New-PesterContainer -Path .\Celerium.GitHub.Tests.ps1 -Data @{ ModuleName = 'Celerium.GitHub'; Version = '2.0.0'; BuildTarget = 'notBuilt' }
    Invoke-Pester -Container $Container

    Runs the tests against the manifest file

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

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name

    $CoreFunctions = @(
        @{ Name = 'Add-GitHubApiKey';               Alias = 'Get-GHAddApiKey' }
        @{ Name = 'Get-GitHubApiKey';               Alias = 'Get-GHApiKey' }
        @{ Name = 'Remove-GitHubApiKey';            Alias = 'Get-GHRemoveApiKey' }
        @{ Name = 'Test-GitHubApiKey';              Alias = 'Get-GHTestApiKey' }
        @{ Name = 'Add-GitHubBaseUri';              Alias = 'Get-GHAddBaseUri' }
        @{ Name = 'Get-GitHubBaseUri';              Alias = 'Get-GHBaseUri' }
        @{ Name = 'Remove-GitHubBaseUri';           Alias = 'Get-GHRemoveBaseUri' }
        @{ Name = 'Initialize-GitHubModuleSettings'; Alias = 'Get-GHInitializeModuleSettings' }
        @{ Name = 'Export-GitHubModuleSettings';    Alias = 'Get-GHExportModuleSettings' }
        @{ Name = 'Import-GitHubModuleSettings';    Alias = 'Get-GHImportModuleSettings' }
        @{ Name = 'Get-GitHubModuleSettings';       Alias = 'Get-GHModuleSettings' }
        @{ Name = 'Remove-GitHubModuleSettings';    Alias = 'Get-GHRemoveModuleSettings' }
        @{ Name = 'Get-GitHubLastResponse';         Alias = 'Get-GHLastResponse' }
        @{ Name = 'Invoke-GitHubRequest';           Alias = 'Get-GHInvokeRequest' }
    )

    $PrivateFunctions = @(
        'Send-GitHubHttpRequest', 'ConvertTo-GitHubQueryString', 'Resolve-GitHubRequestPath', 'ConvertFrom-GitHubResponse',
        'Get-GitHubLinkHeader', 'New-GitHubErrorRecord', 'Wait-GitHubRetry', 'Get-GitHubAuthorizationHeader',
        'Update-GitHubLastResponse', 'Initialize-GitHubModuleState'
    ) | ForEach-Object { @{ Name = $_ } }
}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    $ModulePath     = Get-TestModulePath -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget
    $ModulePsd1     = Join-Path -Path $ModulePath -ChildPath "$ModuleName.psd1"
    $ModulePsm1     = Join-Path -Path $ModulePath -ChildPath "$ModuleName.psm1"

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget

    $Module         = Get-Module -Name $ModuleName
    $Manifest       = Import-PowerShellDataFile -Path $ModulePsd1
    $ModuleFiles    = Get-ChildItem -Path $ModulePath -File -Recurse

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" {

    Context "[ $ModuleName.psd1 ] general manifest data" {

        It "Manifest [ RootModule ] has valid data" {
            $Module.RootModule | Should -Be 'Celerium.GitHub.psm1'
        }

        It "Manifest [ ModuleVersion ] has valid data" {
            $Module.Version | Should -BeGreaterOrEqual ([version]$Version)
        }

        It "Manifest [ GUID ] has valid data" {
            $Module.GUID.ToString() | Should -Be 'c12f2a20-3350-46d5-ae20-68db5d56dcf2'
        }

        It "Manifest [ Author ] & [ CompanyName ] have valid data" {
            $Module.Author      | Should -Be 'David Schulte'
            $Module.CompanyName | Should -Be 'Celerium'
        }

        It "Manifest [ Description ] mentions the GitHub REST API" {
            $Module.Description | Should -Match 'GitHub REST API'
        }

        It "Manifest [ PowerShellVersion ] is 5.1 & both editions are supported" {
            $Module.PowerShellVersion | Should -Be ([version]'5.1')
            $Manifest.CompatiblePSEditions | Should -Contain 'Desktop'
            $Manifest.CompatiblePSEditions | Should -Contain 'Core'
        }

        It "Manifest has no [ NestedModules ]" {
            ($Module.NestedModules | Measure-Object).Count | Should -Be 0
        }

        It "Manifest [ CmdletsToExport ] & [ VariablesToExport ] are empty" {
            ($Module.ExportedCmdlets).Count     | Should -Be 0
            ($Module.ExportedVariables).Count   | Should -Be 0
        }

        It "Manifest [ Tags ] has valid data" {
            $Module.PrivateData.PSData.Tags | Should -Contain 'Celerium'
            $Module.PrivateData.PSData.Tags | Should -Contain 'GitHub'
        }

        It "Manifest [ LicenseUri ] & [ ProjectUri ] have valid data" {
            $Module.LicenseUri  | Should -Be 'https://github.com/Celerium/Celerium.GitHub/blob/main/LICENSE'
            $Module.ProjectUri  | Should -Be 'https://github.com/Celerium/Celerium.GitHub'
        }

    }

    Context "[ $ModuleName.psd1 ] module import test" {

        It "Module files exist" {
            $ModulePsd1 | Should -Exist
            $ModulePsm1 | Should -Exist
        }

        It "Module contains only PowerShell files & the spec" {
            $Allowed = @('.ps1', '.psm1', '.psd1', '.json')
            foreach ($Extension in ($ModuleFiles | Group-Object -Property Extension).Name) { $Extension | Should -BeIn $Allowed }
        }

        It "Should pass Test-ModuleManifest" {
            $null = Test-ModuleManifest -Path $ModulePsd1 -ErrorAction SilentlyContinue -ErrorVariable ErrorModuleManifest
            [bool]$ErrorModuleManifest | Should -Be $false
        }

        It "Should import successfully" {
            Import-Module -Name $ModulePsd1 -Force -ErrorAction SilentlyContinue -ErrorVariable ErrorModuleImport
            [bool]$ErrorModuleImport | Should -Be $false
            Reset-TestModuleState -ModuleName $ModuleName
        }

        It "Importing does not make a network call or create a HTTP client" {
            # Import a fresh copy in a separate session with an unreachable proxy
            $Command = "`$env:HTTPS_PROXY='http://127.0.0.1:9'; `$env:HTTP_PROXY='http://127.0.0.1:9'; `$env:GITHUB_TOKEN=`$null; " +
                      "`$Watch = [System.Diagnostics.Stopwatch]::StartNew(); Import-Module '$ModulePsd1' -Force; `$Watch.Stop(); " +
                      "`$S = & (Get-Module '$ModuleName') { @{ Client = `$null -ne `$Script:GitHubModuleHttpClient; Last = `$null -ne `$Script:GitHubModuleLastResponse } }; " +
                      "'{0}|{1}' -f `$S.Client, `$S.Last"
            $Shell  = if ($PSVersionTable.PSEdition -eq 'Core') { (Get-Process -Id $PID).Path } else { 'powershell.exe' }
            $Output = & $Shell -NoProfile -NonInteractive -Command $Command
            ($Output | Select-Object -Last 1) | Should -Be 'False|False'
        }

        It "Importing does not create global variables" {
            $Globals = @(Get-Variable -Scope Global | Where-Object { $_.Name -like '*GitHubModule*' })
            $Globals.Count | Should -Be 0
        }

        It "Default module state is set" {
            $State = & (Get-Module -Name $ModuleName) {
                @{
                    BaseUri     = $Script:GitHubModuleBaseUri
                    UploadUri   = $Script:GitHubModuleUploadUri
                    ApiVersion  = $Script:GitHubModuleApiVersion
                    UserAgent   = $Script:GitHubModuleUserAgent
                    Depth       = $Script:GitHubModuleJsonConversionDepth
                    Retries     = $Script:GitHubModuleMaxRetryCount
                    Wait        = $Script:GitHubModuleMaxRateLimitWaitSeconds
                    Timeout     = $Script:GitHubModuleTimeoutSeconds
                    ApiKey      = $Script:GitHubModuleApiKey
                }
            }
            $State.BaseUri      | Should -Be 'https://api.github.com'
            $State.UploadUri    | Should -Be 'https://uploads.github.com'
            $State.ApiVersion   | Should -Be '2026-03-10'
            $State.UserAgent    | Should -Match '^Celerium\.GitHub/\d+\.\d+\.\d+ \(PowerShell '
            $State.UserAgent    | Should -Match ([regex]::Escape($Manifest.ModuleVersion))
            $State.Depth        | Should -Be 100
            $State.Retries      | Should -Be 3
            $State.Wait         | Should -Be 300
            $State.Timeout      | Should -Be 100
            $State.ApiKey       | Should -BeNullOrEmpty
        }

    }

    Context "[ $ModuleName ] export surface" {

        It "Exports the core command [ <Name> ]" -ForEach $CoreFunctions {
            $Module.ExportedFunctions.Keys | Should -Contain $Name
            (Get-Command -Name $Name -Module $ModuleName).CommandType | Should -Be 'Function'
        }

        It "Exports the alias [ <Alias> ] for [ <Name> ]" -ForEach $CoreFunctions {
            $Module.ExportedAliases.Keys | Should -Contain $Alias
            $Module.ExportedAliases[$Alias].ReferencedCommand.Name | Should -Be $Name
        }

        It "Alias [ <Alias> ] follows the naming rule" -ForEach $CoreFunctions {
            $Verb, $Noun = $Name -split '-', 2
            $Expected = 'Get-GH' + $(if ($Verb -ne 'Get') { $Verb }) + ($Noun -replace '^GitHub', '')
            $Alias | Should -Be $Expected
        }

        It "Does not export the private function [ <Name> ]" -ForEach $PrivateFunctions {
            $Module.ExportedFunctions.Keys | Should -Not -Contain $Name
            Get-Command -Name $Name -Module $ModuleName -ErrorAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Every exported alias starts with [ Get-GH ] & is unique" {
            $Aliases = @($Module.ExportedAliases.Keys)
            $Aliases | Should -Not -BeNullOrEmpty
            @($Aliases | Where-Object { $_ -notlike 'Get-GH*' }).Count | Should -Be 0
            @($Aliases | Group-Object | Where-Object { $_.Count -gt 1 }).Count | Should -Be 0
        }

        It "Core commands have comment based help with an example & link" -ForEach $CoreFunctions {
            $Help = Get-Help -Name $Name -Full
            $Help.Synopsis | Should -Not -BeNullOrEmpty
            $Help.Description | Should -Not -BeNullOrEmpty
            @($Help.examples.example).Count | Should -BeGreaterOrEqual 1
            $Help.relatedLinks.navigationLink.uri | Should -Contain "https://celerium.github.io/Celerium.GitHub/site/Core/$Name.html"
        }

    }

}
