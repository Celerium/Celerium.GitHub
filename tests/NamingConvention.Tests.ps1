<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: NamingConvention.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for the naming conventions of the project

.DESCRIPTION
    Pester tests that wrap build\Test-NamingConvention.ps1. The script parses every .ps1 file of
    the module, build, tests, & examples folders (AST, nothing is executed) and the tests assert
    that there are no violations of the function, parameter, variable, & alias rules

    The exported commands & aliases of the module are also checked: every exported command has
    exactly one alias named Get-GH<Noun> (the verb is part of the alias unless it is Get)

    The tests always scan the source files, they do not depend on the BuildTarget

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
    Invoke-Pester -Path .\NamingConvention.Tests.ps1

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

        $ScriptPath = Join-Path -Path (Join-Path -Path (Get-TestRootPath) -ChildPath 'build') -ChildPath 'Test-NamingConvention.ps1'
        $Violations = @(& $ScriptPath -PassThru)

        Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget

        function Format-Violation {
            param ([object[]]$Violation)
            $Lines = @($Violation | Select-Object -First 40 | ForEach-Object { "$($_.File):$($_.Line) [$($_.Rule)] $($_.Name) - $($_.Message)" })
            return "`n" + ($Lines -join "`n") + $(if (@($Violation).Count -gt 40) { "`n... and $(@($Violation).Count - 40) more" })
        }

    }

    AfterAll{
        Remove-TestModule -ModuleName $ModuleName
    }

#EndRegion  [ Prerequisites ]

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" -Tag 'Quality' {

    Context 'Source files (Test-NamingConvention.ps1)' {

        It 'Should have the script' {
            $ScriptPath | Should -Exist
        }

        It 'Should have no parse errors' {
            $Found = @($Violations | Where-Object { $_.Rule -eq 'ParseError' })
            $Found.Count | Should -Be 0 -Because (Format-Violation $Found)
        }

        It 'Should use approved verbs & PascalCase function names' {
            $Found = @($Violations | Where-Object { $_.Rule -in 'FunctionVerb', 'FunctionName' })
            $Found.Count | Should -Be 0 -Because (Format-Violation $Found)
        }

        It 'Should use PascalCase parameter names' {
            $Found = @($Violations | Where-Object { $_.Rule -eq 'ParameterName' })
            $Found.Count | Should -Be 0 -Because (Format-Violation $Found)
        }

        It 'Should use PascalCase variable names' {
            $Found = @($Violations | Where-Object { $_.Rule -eq 'VariableName' })
            $Found.Count | Should -Be 0 -Because (Format-Violation $Found)
        }

        It 'Should not call commands by an alias' {
            $Found = @($Violations | Where-Object { $_.Rule -eq 'AliasUsage' })
            $Found.Count | Should -Be 0 -Because (Format-Violation $Found)
        }

    }

    Context "[ $ModuleName ] exported commands & aliases" {

        It 'Should give every exported command exactly one Get-GH alias' {
            $Module     = Get-Module -Name $ModuleName
            $Aliases    = @{}
            foreach ($Alias in $Module.ExportedAliases.Values) { $Aliases[$Alias.Definition] = @($Aliases[$Alias.Definition]) + $Alias.Name }

            $Bad = foreach ($Name in $Module.ExportedFunctions.Keys) {
                $Expected = 'Get-GH' + (($Name -replace '^Get-GitHub', '') -replace '^(?<Verb>[A-Za-z]+)-GitHub', '${Verb}')
                $Found = @($Aliases[$Name] | Where-Object { $_ })
                if ($Found.Count -ne 1 -or $Found[0] -cne $Expected) { "$Name (expected $Expected, found $($Found -join ', '))" }
            }
            @($Bad).Count | Should -Be 0 -Because ("`n" + ((@($Bad) | Select-Object -First 30) -join "`n"))
        }

        It 'Should have unique aliases' {
            $Names = @((Get-Module -Name $ModuleName).ExportedAliases.Keys)
            @($Names | Group-Object | Where-Object { $_.Count -gt 1 }).Count | Should -Be 0
        }

        It 'Should only export Verb-GitHub commands' {
            $Bad = @((Get-Module -Name $ModuleName).ExportedFunctions.Keys | Where-Object { $_ -cnotmatch '^[A-Z][A-Za-z]+-GitHub[A-Z][A-Za-z0-9]*$' })
            $Bad | Should -BeNullOrEmpty -Because "[ $($Bad -join ', ') ] do not match Verb-GitHubNoun"
        }

    }

}
