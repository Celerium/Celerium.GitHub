<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: HelpComment.Tests.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        EMAIL:   celerium@Celerium.org

.SYNOPSIS
    Pester tests for the comment based help of every function in the module

.DESCRIPTION
    Pester tests for the comment based help of every function in the module

    The module has ~1,300 commands so the help is not read with Get-Help (too slow). Every file
    of the module is parsed once (AST & comment tokens) & the help keywords are read from the
    comment block of each exported function. The tests are aggregated, there is one test per rule
    & the failure message lists every offending command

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
    Invoke-Pester -Path .\HelpComment.Tests.ps1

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

        Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget

        $ModulePath         = Get-TestModulePath -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget
        $ExportedFunctions  = @((Get-Module -Name $ModuleName).ExportedFunctions.Keys)
        $CommonParameters   = @([System.Management.Automation.Cmdlet]::CommonParameters) + @([System.Management.Automation.Cmdlet]::OptionalCommonParameters)

        # Parse every file once & read the help block of each exported function
        $HelpByFunction = @{}

        foreach ($File in @(Get-ChildItem -Path $ModulePath -Filter '*.ps1' -Recurse -File) + @(Get-ChildItem -Path $ModulePath -Filter '*.psm1' -File)) {

            $Tokens = $null
            $ParseErrors = $null
            $Ast = [System.Management.Automation.Language.Parser]::ParseFile($File.FullName, [ref]$Tokens, [ref]$ParseErrors)

            $Comments = @($Tokens | Where-Object { $_.Kind -eq 'Comment' -and $_.Text.StartsWith('<#') })
            $Functions = $Ast.FindAll({ param($Node) $Node -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)

            foreach ($Function in $Functions) {

                if ($Function.Name -notin $ExportedFunctions) { continue }

                # The help block is inside the function body
                $Block = $Comments | Where-Object { $_.Extent.StartOffset -ge $Function.Extent.StartOffset -and $_.Extent.EndOffset -le $Function.Extent.EndOffset -and $_.Text -match '(?m)^\s*\.SYNOPSIS' } | Select-Object -First 1

                $Help = [pscustomobject]@{ Name = $Function.Name; Found = [bool]$Block; Synopsis = ''; Description = ''; Examples = @(); Notes = ''; Links = @(); Parameters = @{} }

                if ($Block) {

                    $Text = $Block.Text -replace "`r`n", "`n"
                    $Parts = [regex]::Split($Text, '(?m)^\s*\.(?=(?:SYNOPSIS|DESCRIPTION|PARAMETER|EXAMPLE|NOTES|LINK|INPUTS|OUTPUTS|ROLE|COMPONENT|FUNCTIONALITY|FORWARDHELPTARGETNAME|FORWARDHELPCATEGORY|REMOTEHELPRUNSPACE|EXTERNALHELP)\b)')

                    foreach ($Part in $Parts | Select-Object -Skip 1) {
                        $Keyword = ($Part -split '\s', 2)[0]
                        $Body    = $Part.Substring($Keyword.Length)
                        $Body    = ($Body -replace '#>\s*$', '').Trim()

                        switch ($Keyword) {
                            'SYNOPSIS'      { $Help.Synopsis = $Body }
                            'DESCRIPTION'   { $Help.Description = $Body }
                            'NOTES'         { $Help.Notes = $Body }
                            'LINK'          { if ($Body) { $Help.Links += $Body } }
                            'EXAMPLE'       { $Help.Examples += $Body }
                            'PARAMETER'     { $Lines = $Body -split "`n", 2; $Help.Parameters[$Lines[0].Trim()] = if ($Lines.Count -gt 1) { $Lines[1].Trim() } else { '' } }
                        }
                    }

                }

                $HelpByFunction[$Function.Name] = $Help

            }

        }

        # Describes a list of offenders so a failure names every command
        function Format-Offender {
            param ([object[]]$Name)
            $List = @($Name | Select-Object -First 25) -join ', '
            if (@($Name).Count -gt 25) { $List += " ... and $(@($Name).Count - 25) more" }
            return "[ $(@($Name).Count) ] commands: $List"
        }

    }

    AfterAll{
        Remove-TestModule -ModuleName $ModuleName
    }

#EndRegion  [ Prerequisites ]

Describe "Testing the [ $BuildTarget ] version of [ $ModuleName ] with [ $PesterTestName ]" {

    Context "[ $ModuleName ] comment based help" {

        It 'Should find the help of every exported function' {
            $Missing = @($ExportedFunctions | Where-Object { -not $HelpByFunction.ContainsKey($_) -or -not $HelpByFunction[$_].Found } | Sort-Object)
            $Missing | Should -BeNullOrEmpty -Because (Format-Offender $Missing)
            $ExportedFunctions.Count | Should -BeGreaterThan 0
        }

        It 'Should have a synopsis' {
            $Bad = @($HelpByFunction.Values | Where-Object { -not $_.Synopsis } | ForEach-Object { $_.Name } | Sort-Object)
            $Bad | Should -BeNullOrEmpty -Because (Format-Offender $Bad)
        }

        It 'Should have a description' {
            $Bad = @($HelpByFunction.Values | Where-Object { -not $_.Description } | ForEach-Object { $_.Name } | Sort-Object)
            $Bad | Should -BeNullOrEmpty -Because (Format-Offender $Bad)
        }

        It 'Should have at least one example with code' {
            $Bad = @($HelpByFunction.Values | Where-Object { $_.Examples.Count -lt 1 -or @($_.Examples | Where-Object { -not $_ }).Count } | ForEach-Object { $_.Name } | Sort-Object)
            $Bad | Should -BeNullOrEmpty -Because (Format-Offender $Bad)
        }

        It 'Should have a note' {
            $Bad = @($HelpByFunction.Values | Where-Object { -not $_.Notes } | ForEach-Object { $_.Name } | Sort-Object)
            $Bad | Should -BeNullOrEmpty -Because (Format-Offender $Bad)
        }

        It 'Should have a link' {
            $Bad = @($HelpByFunction.Values | Where-Object { $_.Links.Count -lt 1 } | ForEach-Object { $_.Name } | Sort-Object)
            $Bad | Should -BeNullOrEmpty -Because (Format-Offender $Bad)
        }

        It 'Should describe every parameter' {
            $Bad = foreach ($Help in $HelpByFunction.Values) {
                $Command = Get-Command -Name $Help.Name -Module $ModuleName
                $Undocumented = @($Command.Parameters.Keys | Where-Object { $_ -notin $CommonParameters -and -not $Help.Parameters[$_] })
                if ($Undocumented.Count) { "$($Help.Name) (-$($Undocumented -join ', -'))" }
            }
            @($Bad) | Should -BeNullOrEmpty -Because (Format-Offender @($Bad | Sort-Object))
        }

        It 'Should not document parameters that do not exist' {
            $Bad = foreach ($Help in $HelpByFunction.Values) {
                $Command = Get-Command -Name $Help.Name -Module $ModuleName
                $Extra = @($Help.Parameters.Keys | Where-Object { $_ -notin $Command.Parameters.Keys })
                if ($Extra.Count) { "$($Help.Name) (-$($Extra -join ', -'))" }
            }
            @($Bad) | Should -BeNullOrEmpty -Because (Format-Offender @($Bad | Sort-Object))
        }

        It 'Should link to the Celerium.GitHub documentation or the GitHub documentation' {
            $Bad = @($HelpByFunction.Values | Where-Object { $_.Links.Count -and -not (@($_.Links | Where-Object { $_ -match '^https://(docs\.github\.com|celerium\.github\.io|github\.com|celerium\.org)' }).Count) } | ForEach-Object { $_.Name } | Sort-Object)
            $Bad | Should -BeNullOrEmpty -Because (Format-Offender $Bad)
        }

    }

}
