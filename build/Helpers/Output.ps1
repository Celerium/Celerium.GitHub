<#
.NOTES
    NAME: Output.ps1
    Type: PowerShell

.SYNOPSIS
    File, manifest, & csv helper functions for build\New-PublicFunctions.ps1

.DESCRIPTION
    Dot-sourced by New-PublicFunctions.ps1

    This file only defines functions, running it does nothing
#>

#Requires -Version 7.0

function Get-PublicCommandInfo {
    # Scans every .ps1 file below a folder with the AST & returns the functions & the aliases they declare
    param (
        [Parameter(Mandatory = $true)]
        [string]$Path,
        [string[]]$ExcludeFolder = @()
    )

    if (-not (Test-Path -Path $Path -PathType Container)) { return }

    $Files = Get-ChildItem -Path $Path -Filter '*.ps1' -File -Recurse | Where-Object {
        $Relative = $_.DirectoryName.Substring($Path.TrimEnd('\', '/').Length).TrimStart('\', '/')
        $Top      = ($Relative -split '[\\/]')[0]
        $ExcludeFolder -notcontains $Top
    }

    foreach ($File in $Files) {

        $Errors = $null
        $Ast    = [System.Management.Automation.Language.Parser]::ParseFile($File.FullName, [ref]$null, [ref]$Errors)
        if ($Errors) { throw "Parse error in [ $($File.FullName) ]: $($Errors[0].Message)" }

        $Functions = $Ast.FindAll({ $args[0] -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)
        foreach ($Function in $Functions) {

            $Aliases = [System.Collections.Generic.List[string]]::new()
            $Attributes = @()
            if ($Function.Body.ParamBlock) { $Attributes = @($Function.Body.ParamBlock.Attributes) }
            foreach ($Attribute in ($Attributes | Where-Object { $_.TypeName.Name -eq 'Alias' })) {
                foreach ($Argument in $Attribute.PositionalArguments) { $Aliases.Add([string]$Argument.Value) }
            }

            [PSCustomObject]@{
                Name        = $Function.Name
                Aliases     = @($Aliases)
                File        = $File.FullName
                Folder      = $File.DirectoryName
            }
        }
    }
}

function Write-GeneratedFile {
    # Writes UTF-8 (no BOM) text with LF line endings, only when the content changed. Returns Created, Updated, or Unchanged
    param (
        [Parameter(Mandatory = $true)] [string]$Path,
        [Parameter(Mandatory = $true)] [string]$Text
    )

    $Text = $Text.Replace("`r`n", "`n")
    $Encoding = [System.Text.UTF8Encoding]::new($false)

    if (Test-Path -Path $Path -PathType Leaf) {
        if ([System.IO.File]::ReadAllText($Path, $Encoding) -ceq $Text) { return 'Unchanged' }
        [System.IO.File]::WriteAllText($Path, $Text, $Encoding)
        return 'Updated'
    }

    $Folder = Split-Path -Path $Path -Parent
    if (-not (Test-Path -Path $Folder -PathType Container)) { [void](New-Item -Path $Folder -ItemType Directory -Force) }
    [System.IO.File]::WriteAllText($Path, $Text, $Encoding)
    return 'Created'
}

function Update-ManifestExportList {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'The caller (New-PublicFunctions.ps1) checks ShouldProcess before calling this helper')]
    # Replaces the value of FunctionsToExport & AliasesToExport, everything else in the manifest is kept as it is
    param (
        [Parameter(Mandatory = $true)] [string]$ManifestPath,
        [Parameter(Mandatory = $true)] [string[]]$Functions,
        [Parameter(Mandatory = $true)] [string[]]$Aliases
    )

    $Encoding   = [System.Text.UTF8Encoding]::new($false)
    $Original   = [System.IO.File]::ReadAllText($ManifestPath)
    $NewLine    = if ($Original.Contains("`r`n")) { "`r`n" } else { "`n" }

    $Format = {
        param([string]$Key, [string[]]$Names)
        $Items = ($Names | ForEach-Object { "        '$_'" }) -join ",$NewLine"
        "$Key = @($NewLine$Items$NewLine    )"
    }

    $Text = $Original
    foreach ($Entry in @(@('FunctionsToExport', $Functions), @('AliasesToExport', $Aliases))) {
        $Pattern = "(?s)$($Entry[0])\s*=\s*(?:'[^']*'|@\([^)]*\))"
        if (-not [regex]::IsMatch($Text, $Pattern)) { throw "The manifest [ $ManifestPath ] has no $($Entry[0]) entry" }
        $Replacement = & $Format $Entry[0] $Entry[1]
        $Text = [regex]::Replace($Text, $Pattern, { $Replacement }, 1)
    }

    if ($Text -cne $Original) {
        [System.IO.File]::WriteAllText($ManifestPath, $Text, $Encoding)
        return $true
    }
    return $false
}
