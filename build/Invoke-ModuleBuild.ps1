<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Invoke-ModuleBuild.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2023-04-1
        EMAIL:   celerium@Celerium.org
        Updated: 2026-11-22

    TODO:

.SYNOPSIS
    Builds & prepares a PowerShell module for deployment

.DESCRIPTION
    The Invoke-ModuleBuild.ps1 script builds & prepares a PowerShell
    module for deployment with ModuleBuilder

    The built module (build\<ModuleName>\<Version>) contains the module manifest & a single
    .psm1 file with every private & public function (about 1,300 commands)

    The 14 MB OpenAPI spec is NOT copied into the built module. The module never reads it at
    runtime (the generated functions already contain every endpoint, parameter, & help text), so
    shipping it would only slow down installs and downloads. The spec lives in docs\ & is only
    used by the build scripts

    The root .psm1 file of the source module is not part of a ModuleBuilder build (only the
    Private & Public folders are merged), so the root .psm1 should only contain the loader of the
    unbuilt module & all state initialization should live in a Private function that runs when it is
    loaded (the current design). Optionally the root .psm1 can contain a source loader region:

        #Region     [ Source Loader ]
            ...dot-sourcing of Private & Public (only used by the unbuilt module)...
        #EndRegion  [ Source Loader ]

    Everything before that region then becomes the Prefix of the built psm1 & everything after the
    region becomes the Suffix. Without the region the root .psm1 is not used

.PARAMETER ModuleName
    The name of the module to build

    Example: Celerium.GitHub

.PARAMETER Version
    The module version (must be a valid System.Version such as PowerShell supports for modules)

.PARAMETER UnversionedOutputDirectory
    Overrides the VersionedOutputDirectory, producing an OutputDirectory without a version number as the last folder

.EXAMPLE
    .\Invoke-ModuleBuild.ps1 -Version 2.0.0

    Compiles the module files located in ..\Celerium.GitHub and builds
    a combined module in ...\build\Celerium.GitHub\2.0.0

.INPUTS
    N/A

.OUTPUTS
    PSCustomObject

.LINK
    https://celerium.org

#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 5.1

#Region  [ Parameters ]

[CmdletBinding(SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$ModuleName = 'Celerium.GitHub',

        [Parameter(Mandatory=$true)]
        [ValidateNotNullOrEmpty()]
        [string]$Version,

        [Parameter(Mandatory=$false)]
        [switch]$UnversionedOutputDirectory
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm) - [ $($PSCmdlet.ParameterSetName) ]"
Write-Verbose ''

#Region     [ Prerequisites ]

$StartDate = Get-Date

try {

    # Not a #Requires statement because that prevents the exit code from reaching the caller when run with -File
    Import-Module -Name ModuleBuilder -RequiredVersion 3.2.18 -ErrorAction Stop -Verbose:$false

    $RootPath           = Split-Path -Path $PSScriptRoot -Parent
    $ModulePath         = Join-Path -Path $RootPath -ChildPath $ModuleName
    $SourcePath         = Join-Path -Path $ModulePath -ChildPath "$ModuleName.psd1"
    $RootModulePath     = Join-Path -Path $ModulePath -ChildPath "$ModuleName.psm1"
    $OutputDirectory    = Join-Path -Path $RootPath -ChildPath 'build'

    if (-not (Test-Path -Path $SourcePath -PathType Leaf)) { throw "The module manifest [ $SourcePath ] was not found" }

}
catch {
    Write-Error $_
    exit 1
}

#EndRegion  [ Prerequisites ]

#Region     [ Build Module ]

try {

    # Split the root psm1 into the Prefix (state initialization) & the Suffix (settings import)
    $Prefix = ''
    $Suffix = ''

    if (Test-Path -Path $RootModulePath -PathType Leaf) {

        $RootText   = [System.IO.File]::ReadAllText($RootModulePath) -replace "`r`n", "`n"
        $Pattern    = '(?ms)^(?<Before>.*?)^[ \t]*#Region[ \t]+\[ Source Loader \][^\n]*\n.*?^[ \t]*#EndRegion[ \t]+\[ Source Loader \][^\n]*\n?(?<After>.*)$'

        if ($RootText -match $Pattern) {
            $Prefix = $Matches['Before']
            $Suffix = $Matches['After']
        }
        else { Write-Verbose 'The root psm1 has no Source Loader region, it is not part of the built module (all state is initialized by the Private functions)' }

    }

    # Only the content of the Prefix & Suffix is used so the text is passed instead of a path
    $Params = @{
        SourcePath      = $SourcePath
        OutputDirectory = $OutputDirectory
        Version         = $Version
        PublicFilter    = 'Public/**/*.ps1'
        Verbose         = $VerbosePreference -eq 'Continue'
        UnversionedOutputDirectory = $UnversionedOutputDirectory
    }
    if ($Prefix.Trim()) { $Params.Prefix = $Prefix.TrimEnd() + "`n" }
    if ($Suffix.Trim()) { $Params.Suffix = $Suffix.Trim() + "`n" }

    if ($PSCmdlet.ShouldProcess($ModuleName, "Build version $Version")) {
        Build-Module @Params
    }

    $BuiltPath = if ($UnversionedOutputDirectory) { Join-Path -Path $OutputDirectory -ChildPath $ModuleName }
                 else { Join-Path -Path (Join-Path -Path $OutputDirectory -ChildPath $ModuleName) -ChildPath $Version }
    $BuiltPsd1 = Join-Path -Path $BuiltPath -ChildPath "$ModuleName.psd1"
    $BuiltPsm1 = Join-Path -Path $BuiltPath -ChildPath "$ModuleName.psm1"

    if (-not $WhatIfPreference) {

        # The module is a single psm1 file, the NestedModules key of old manifests is never carried over
        $Manifest = Test-ModuleManifest -Path $BuiltPsd1 -ErrorAction Stop -Verbose:$false
        if ($Manifest.Version -ne [version]$Version) { throw "The built manifest version [ $($Manifest.Version) ] is not [ $Version ]" }
        if ($Manifest.NestedModules.Count)           { throw 'The built manifest still has NestedModules' }

        $BuiltText = [System.IO.File]::ReadAllText($BuiltPsm1)
        if ($BuiltText -match '(?im)^\s*\.\s+.*\bPublic\b') { throw 'The built psm1 still dot-sources source files' }

        [pscustomobject]@{
            ModuleName      = $ModuleName
            Version         = $Version
            Path            = $BuiltPath
            Functions       = @($Manifest.ExportedFunctions.Keys).Count
            Aliases         = @($Manifest.ExportedAliases.Keys).Count
            PsmSizeMB       = [math]::Round((Get-Item -Path $BuiltPsm1).Length / 1MB, 2)
        }

    }

}
catch {
    Write-Error $_
    exit 1
}

#EndRegion  [ Build Module ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)
