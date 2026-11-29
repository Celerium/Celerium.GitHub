<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Export-GitHubModuleSettings.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Initialize-, Export-, Import-, Get- & Remove-GitHubModuleSettings functions

.DESCRIPTION
    Settings files are only written to Pester's TestDrive, the real user profile is never touched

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

    $InvalidSettings = @(
        @{ Name = 'MaxRetryCount';           Value = -1 }
        @{ Name = 'MaxRetryCount';           Value = 21 }
        @{ Name = 'TimeoutSeconds';          Value = 0 }
        @{ Name = 'JsonConversionDepth';     Value = 0 }
        @{ Name = 'JsonConversionDepth';     Value = 101 }
        @{ Name = 'MaxRateLimitWaitSeconds'; Value = -5 }
        @{ Name = 'ApiVersion';              Value = 'latest' }
    )
}

Describe "Testing the module settings functions with [ $PesterTestName ]" -Tag @('ModuleSettings') {

    BeforeEach {
        Reset-TestModuleState -ModuleName $ModuleName
        $ConfigPath = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString())
    }

    Context "[ Initialize-GitHubModuleSettings ] testing function" {

        It "Has the alias [ Get-GHInitializeModuleSettings ]" {
            (Get-Alias -Name Get-GHInitializeModuleSettings).ResolvedCommand.Name | Should -Be 'Initialize-GitHubModuleSettings'
        }

        It "Starts with the default settings" {
            $Settings = Get-GitHubModuleSettings
            $Settings.ApiVersion                | Should -Be '2026-03-10'
            $Settings.MaxRetryCount             | Should -Be 3
            $Settings.MaxRateLimitWaitSeconds   | Should -Be 300
            $Settings.TimeoutSeconds            | Should -Be 100
            $Settings.JsonConversionDepth       | Should -Be 100
            $Settings.UserAgent                 | Should -Match '^Celerium\.GitHub/'
        }

        It "Changes only the settings that are given" {
            Initialize-GitHubModuleSettings -MaxRetryCount 5 -TimeoutSeconds 30
            $Settings = Get-GitHubModuleSettings
            $Settings.MaxRetryCount | Should -Be 5
            $Settings.TimeoutSeconds | Should -Be 30
            $Settings.ApiVersion | Should -Be '2026-03-10'
            $Settings.MaxRateLimitWaitSeconds | Should -Be 300
        }

        It "Changes the API version, user agent, depth & wait" {
            Initialize-GitHubModuleSettings -ApiVersion '2022-11-28' -UserAgent 'Tool/1' -JsonConversionDepth 10 -MaxRateLimitWaitSeconds 20
            $Settings = Get-GitHubModuleSettings
            $Settings.ApiVersion | Should -Be '2022-11-28'
            $Settings.UserAgent | Should -Be 'Tool/1'
            $Settings.JsonConversionDepth | Should -Be 10
            $Settings.MaxRateLimitWaitSeconds | Should -Be 20
        }

        It "Resets the settings with -Reset" {
            Initialize-GitHubModuleSettings -MaxRetryCount 9 -ApiVersion '2022-11-28' -UserAgent 'Tool/1'
            Initialize-GitHubModuleSettings -Reset
            $Settings = Get-GitHubModuleSettings
            $Settings.MaxRetryCount | Should -Be 3
            $Settings.ApiVersion | Should -Be '2026-03-10'
            $Settings.UserAgent | Should -Match '^Celerium\.GitHub/'
        }

        It "Keeps the key & base uri on -Reset" {
            Add-GitHubApiKey -ApiKey 'tok'
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3'
            Initialize-GitHubModuleSettings -Reset
            Get-GitHubApiKey -AsPlainText | Should -Be 'tok'
            Get-GitHubBaseUri | Should -Be 'https://ghe.example.com/api/v3'
        }

        It "Applies -Reset before the other parameters" {
            Initialize-GitHubModuleSettings -MaxRetryCount 9
            Initialize-GitHubModuleSettings -Reset -TimeoutSeconds 12
            $Settings = Get-GitHubModuleSettings
            $Settings.MaxRetryCount | Should -Be 3
            $Settings.TimeoutSeconds | Should -Be 12
        }

        It "Rejects <Name> = <Value>" -ForEach $InvalidSettings {
            $Parameters = @{ $Name = $Value }
            { Initialize-GitHubModuleSettings @Parameters } | Should -Throw
        }

    }

    Context "[ Export-GitHubModuleSettings ] & [ Import-GitHubModuleSettings ] testing functions" {

        It "Have the aliases" {
            (Get-Alias -Name Get-GHExportModuleSettings).ResolvedCommand.Name | Should -Be 'Export-GitHubModuleSettings'
            (Get-Alias -Name Get-GHImportModuleSettings).ResolvedCommand.Name | Should -Be 'Import-GitHubModuleSettings'
        }

        It "Writes a valid settings file" {
            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath -GitHubConfigFile 'test.psd1' -WarningAction SilentlyContinue
            $File = Join-Path -Path $ConfigPath -ChildPath 'test.psd1'
            $File | Should -Exist
            $Data = Import-PowerShellDataFile -Path $File
            $Data.BaseUri | Should -Be 'https://api.github.com'
            $Data.ApiVersion | Should -Be '2026-03-10'
            $Data.ContainsKey('ApiKey') | Should -BeFalse
        }

        It "Round trips every setting, the uris & the key" {
            Add-GitHubApiKey -ApiKey 'ghp_roundtrip_secret'
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3' -UploadUri 'https://ghe.example.com/uploads'
            Initialize-GitHubModuleSettings -ApiVersion '2022-11-28' -MaxRetryCount 7 -MaxRateLimitWaitSeconds 99 -TimeoutSeconds 45 -JsonConversionDepth 20 -UserAgent "It's/1.0"

            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath -WarningAction SilentlyContinue
            (Join-Path -Path $ConfigPath -ChildPath 'config.psd1') | Should -Exist

            Remove-GitHubApiKey -Confirm:$false
            Remove-GitHubBaseUri -Confirm:$false
            Initialize-GitHubModuleSettings -Reset
            Get-GitHubBaseUri | Should -Be 'https://api.github.com'

            Import-GitHubModuleSettings -GitHubConfigPath $ConfigPath

            $Settings = Get-GitHubModuleSettings
            $Settings.BaseUri                   | Should -Be 'https://ghe.example.com/api/v3'
            $Settings.UploadUri                 | Should -Be 'https://ghe.example.com/uploads'
            $Settings.ApiVersion                | Should -Be '2022-11-28'
            $Settings.MaxRetryCount             | Should -Be 7
            $Settings.MaxRateLimitWaitSeconds   | Should -Be 99
            $Settings.TimeoutSeconds            | Should -Be 45
            $Settings.JsonConversionDepth       | Should -Be 20
            $Settings.UserAgent                 | Should -Be "It's/1.0"
            $Settings.ApiKeySet                 | Should -BeTrue
            Get-GitHubApiKey -AsPlainText       | Should -Be 'ghp_roundtrip_secret'
        }

        It "Does not store the key as plain text" -Skip:(-not ($PSVersionTable.PSEdition -eq 'Desktop' -or $IsWindows)) {
            Add-GitHubApiKey -ApiKey 'ghp_plain_text_check'
            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath
            (Get-Content -Path (Join-Path -Path $ConfigPath -ChildPath 'config.psd1') -Raw) | Should -Not -Match 'ghp_plain_text_check'
        }

        It "Uses a custom file name" {
            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath -GitHubConfigFile 'MyConfig.psd1'
            (Join-Path -Path $ConfigPath -ChildPath 'MyConfig.psd1') | Should -Exist
            (Join-Path -Path $ConfigPath -ChildPath 'config.psd1') | Should -Not -Exist
        }

        It "Does not write a file with -WhatIf" {
            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath -WhatIf
            $ConfigPath | Should -Not -Exist
        }

        It "Warns that the key is not encrypted on non Windows systems" -Skip:($PSVersionTable.PSEdition -eq 'Desktop' -or $IsWindows) {
            Add-GitHubApiKey -ApiKey 'tok'
            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath -WarningVariable ExportWarning
            "$ExportWarning" | Should -Match 'NOT encrypted'
        }

        It "Writes an error when the file to import does not exist" {
            { Import-GitHubModuleSettings -GitHubConfigPath $ConfigPath -ErrorAction Stop } | Should -Throw '*not found*'
        }

        It "Only changes the values that are in the file" {
            $null = New-Item -Path $ConfigPath -ItemType Directory -Force
            Set-Content -Path (Join-Path -Path $ConfigPath -ChildPath 'config.psd1') -Value "@{ MaxRetryCount = 8 }"
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3'
            Import-GitHubModuleSettings -GitHubConfigPath $ConfigPath
            (Get-GitHubModuleSettings).MaxRetryCount | Should -Be 8
            Get-GitHubBaseUri | Should -Be 'https://ghe.example.com/api/v3'
        }

        It "Does not use the network" {
            Mock -ModuleName $ModuleName Send-GitHubHttpRequest { throw 'network used' }
            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath -WarningAction SilentlyContinue
            Import-GitHubModuleSettings -GitHubConfigPath $ConfigPath
            Should -Invoke -ModuleName $ModuleName Send-GitHubHttpRequest -Times 0 -Exactly
        }

    }

    Context "[ Get-GitHubModuleSettings ] testing function" {

        It "Has the alias [ Get-GHModuleSettings ]" {
            (Get-Alias -Name Get-GHModuleSettings).ResolvedCommand.Name | Should -Be 'Get-GitHubModuleSettings'
        }

        It "Reports the settings file state" {
            $Before = Get-GitHubModuleSettings -GitHubConfigPath $ConfigPath
            $Before.ConfigFileExists | Should -BeFalse
            $Before.ConfigFilePath   | Should -Be (Join-Path -Path $ConfigPath -ChildPath 'config.psd1')
            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath -WarningAction SilentlyContinue
            (Get-GitHubModuleSettings -GitHubConfigPath $ConfigPath).ConfigFileExists | Should -BeTrue
        }

        It "Uses ~/Celerium.GitHub/config.psd1 by default" {
            $Expected = Join-Path -Path (Join-Path -Path ([System.Environment]::GetFolderPath('UserProfile')) -ChildPath 'Celerium.GitHub') -ChildPath 'config.psd1'
            (Get-GitHubModuleSettings).ConfigFilePath | Should -Be $Expected
        }

        It "Never returns the token" {
            Add-GitHubApiKey -ApiKey 'ghp_hidden'
            $Settings = Get-GitHubModuleSettings
            ($Settings | ConvertTo-Json -Depth 3) | Should -Not -Match 'ghp_hidden'
            $Settings.ApiKeySet | Should -BeTrue
        }

    }

    Context "[ Remove-GitHubModuleSettings ] testing function" {

        It "Has the alias [ Get-GHRemoveModuleSettings ]" {
            (Get-Alias -Name Get-GHRemoveModuleSettings).ResolvedCommand.Name | Should -Be 'Remove-GitHubModuleSettings'
        }

        It "Deletes the settings file" {
            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath -WarningAction SilentlyContinue
            Remove-GitHubModuleSettings -GitHubConfigPath $ConfigPath -Confirm:$false
            (Join-Path -Path $ConfigPath -ChildPath 'config.psd1') | Should -Not -Exist
        }

        It "Keeps the file with -WhatIf" {
            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath -WarningAction SilentlyContinue
            Remove-GitHubModuleSettings -GitHubConfigPath $ConfigPath -WhatIf
            (Join-Path -Path $ConfigPath -ChildPath 'config.psd1') | Should -Exist
        }

        It "Keeps the in-memory state without -AndVariables" {
            Add-GitHubApiKey -ApiKey 'tok'
            Export-GitHubModuleSettings -GitHubConfigPath $ConfigPath -WarningAction SilentlyContinue
            Remove-GitHubModuleSettings -GitHubConfigPath $ConfigPath -Confirm:$false
            Get-GitHubApiKey -AsPlainText | Should -Be 'tok'
        }

        It "Resets the in-memory state with -AndVariables" {
            Add-GitHubApiKey -ApiKey 'tok'
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3'
            Initialize-GitHubModuleSettings -MaxRetryCount 9
            Remove-GitHubModuleSettings -GitHubConfigPath $ConfigPath -AndVariables -Confirm:$false
            Get-GitHubApiKey -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            Get-GitHubBaseUri | Should -Be 'https://api.github.com'
            (Get-GitHubModuleSettings).MaxRetryCount | Should -Be 3
        }

        It "Does not fail when there is no file" {
            { Remove-GitHubModuleSettings -GitHubConfigPath $ConfigPath -Confirm:$false } | Should -Not -Throw
        }

    }

}
