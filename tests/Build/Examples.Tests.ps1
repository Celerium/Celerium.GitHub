<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Examples.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests that validate the example scripts

.DESCRIPTION
    Pester tests that parse every script in the examples folder (nothing is executed) &
    verify that

        - the script has no syntax errors & no hardcoded token
        - every Celerium.GitHub command that is used exists in the module
        - every parameter that is used with a literal (not splatted) command call exists
        - commands are called by their full name (no aliases of the module)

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
    Invoke-Pester -Path .\Examples.Tests.ps1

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

        $TestsPath = $PSScriptRoot
        while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
        $ExamplePath = Join-Path -Path (Split-Path -Path $TestsPath -Parent) -ChildPath 'examples'

        # Pester only exposes the keys of hashtables as variables in -ForEach tests
        $ExampleFiles = @(Get-ChildItem -Path $ExamplePath -Filter '*.ps1' -File | ForEach-Object { @{ FileName = $_.Name; FullName = $_.FullName } })

    }

    BeforeAll {

        $TestsPath = $PSScriptRoot
        while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
        . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

        Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget

        $Module         = Get-Module -Name $ModuleName
        $CommonNames    = @([System.Management.Automation.Cmdlet]::CommonParameters) + @([System.Management.Automation.Cmdlet]::OptionalCommonParameters)

    }

    AfterAll{
        Remove-TestModule -ModuleName $ModuleName
    }

#EndRegion  [ Prerequisites ]

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" -Tag 'Build' {

    Context 'Example [ <FileName> ]' -ForEach $ExampleFiles {

        BeforeAll {
            $ParseErrors = $null
            $Ast = [System.Management.Automation.Language.Parser]::ParseFile($FullName, [ref]$null, [ref]$ParseErrors)
            $Commands = @($Ast.FindAll({ param($Node) $Node -is [System.Management.Automation.Language.CommandAst] }, $true))
        }

        It 'Should have no syntax errors' {
            $ParseErrors | Should -BeNullOrEmpty
        }

        It 'Should not contain a hardcoded token' {
            (Get-Content -Path $FullName -Raw) | Should -Not -Match '(ghp_|gho_|ghs_|ghu_|github_pat_)[A-Za-z0-9_]{10,}'
        }

        It 'Should only use commands & parameters that exist' {
            $Bad = foreach ($Command in $Commands) {

                $Name = $Command.GetCommandName()
                if ($Name -notmatch '-(GitHub|GH)' -and $Name -notmatch '^Get-GH') { continue }

                $Found = $Module.ExportedFunctions[$Name]
                if (-not $Found) { "command [ $Name ] does not exist (line $($Command.Extent.StartLineNumber))"; continue }

                foreach ($Element in $Command.CommandElements | Where-Object { $_ -is [System.Management.Automation.Language.CommandParameterAst] }) {
                    $Matched = @($Found.Parameters.Keys | Where-Object { $_ -like "$($Element.ParameterName)*" })
                    if (-not $Matched -and $Element.ParameterName -notin $CommonNames) { "parameter [ -$($Element.ParameterName) ] of [ $Name ] does not exist (line $($Command.Extent.StartLineNumber))" }
                }

            }
            @($Bad) | Should -BeNullOrEmpty -Because ("`n" + (@($Bad) -join "`n"))
        }

        It 'Should call commands by their full name' {
            $Aliases = @($Module.ExportedAliases.Keys)
            $Bad = @($Commands | Where-Object { $_.GetCommandName() -in $Aliases } | ForEach-Object { $_.GetCommandName() })
            $Bad | Should -BeNullOrEmpty
        }

    }

}
