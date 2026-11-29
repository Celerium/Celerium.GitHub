<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Add-GitHubBaseUri.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Add-GitHubBaseUri, Get-GitHubBaseUri & Remove-GitHubBaseUri functions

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

    $InvalidUris = 'http://api.github.com', 'api.github.com', 'ftp://api.github.com', 'not a uri', 'https://api.github.com/?x=1', 'https://api.github.com/#frag', 'file:///c:/temp' |
        ForEach-Object { @{ Uri = $_ } }
}

Describe "Testing the base uri functions with [ $PesterTestName ]" -Tag @('BaseUri') {

    BeforeEach {
        Reset-TestModuleState -ModuleName $ModuleName
    }

    Context "[ Add-GitHubBaseUri ] testing function" {

        It "Has the alias [ Get-GHAddBaseUri ]" {
            (Get-Alias -Name Get-GHAddBaseUri).ResolvedCommand.Name | Should -Be 'Add-GitHubBaseUri'
        }

        It "Defaults to https://api.github.com" {
            Get-GitHubBaseUri | Should -Be 'https://api.github.com'
            Get-GitHubBaseUri -UploadUri | Should -Be 'https://uploads.github.com'
        }

        It "Sets the base uri" {
            Add-GitHubBaseUri -BaseUri 'https://api.octocorp.ghe.com'
            Get-GitHubBaseUri | Should -Be 'https://api.octocorp.ghe.com'
        }

        It "Accepts a value from the pipeline" {
            'https://api.octocorp.ghe.com' | Add-GitHubBaseUri
            Get-GitHubBaseUri | Should -Be 'https://api.octocorp.ghe.com'
        }

        It "Removes a trailing slash" {
            Add-GitHubBaseUri -BaseUri 'https://api.octocorp.ghe.com/'
            Get-GitHubBaseUri | Should -Be 'https://api.octocorp.ghe.com'
        }

        It "Keeps the path of a GitHub Enterprise Server uri" {
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3/'
            Get-GitHubBaseUri | Should -Be 'https://ghe.example.com/api/v3'
        }

        It "Derives the upload uri of a GitHub Enterprise Server" {
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3'
            Get-GitHubBaseUri -UploadUri | Should -Be 'https://ghe.example.com/api/uploads'
        }

        It "Uses an explicit upload uri" {
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3' -UploadUri 'https://uploads.example.com/'
            Get-GitHubBaseUri -UploadUri | Should -Be 'https://uploads.example.com'
        }

        It "Rejects the invalid uri [ <Uri> ] & keeps the current value" -ForEach $InvalidUris {
            { Add-GitHubBaseUri -BaseUri $Uri } | Should -Throw '*not valid*'
            Get-GitHubBaseUri | Should -Be 'https://api.github.com'
        }

        It "Rejects an invalid upload uri" {
            { Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3' -UploadUri 'http://uploads.example.com' } | Should -Throw '*not valid*'
            Get-GitHubBaseUri | Should -Be 'https://api.github.com'
        }

    }

    Context "[ Get-GitHubBaseUri ] testing function" {

        It "Has the alias [ Get-GHBaseUri ]" {
            (Get-Alias -Name Get-GHBaseUri).ResolvedCommand.Name | Should -Be 'Get-GitHubBaseUri'
        }

    }

    Context "[ Remove-GitHubBaseUri ] testing function" {

        It "Has the alias [ Get-GHRemoveBaseUri ]" {
            (Get-Alias -Name Get-GHRemoveBaseUri).ResolvedCommand.Name | Should -Be 'Remove-GitHubBaseUri'
        }

        It "Resets both uris to the defaults" {
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3'
            Remove-GitHubBaseUri -Confirm:$false
            Get-GitHubBaseUri | Should -Be 'https://api.github.com'
            Get-GitHubBaseUri -UploadUri | Should -Be 'https://uploads.github.com'
        }

        It "Does not reset with -WhatIf" {
            Add-GitHubBaseUri -BaseUri 'https://ghe.example.com/api/v3'
            Remove-GitHubBaseUri -WhatIf
            Get-GitHubBaseUri | Should -Be 'https://ghe.example.com/api/v3'
        }

    }

}
