<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Invoke-HelpContent.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2022-11-26
        EMAIL:   celerium@celerium.org
        Updated: 2026-11-22

    TODO:

.SYNOPSIS
    Calls the Update-HelpContent function to update module markdown help files

.DESCRIPTION
    The Invoke-HelpContent script calls the Update-HelpContent function to
    update module markdown help files

    The help files are created with the Microsoft.PowerShell.PlatyPS module and are written to
    docs\site (one page per command), docs\index.md, & docs\TrackingCSV.md. The output is
    deterministic so a git diff after running the script shows stale documentation

.PARAMETER ModuleName
    The name of the module to update help docs for

.PARAMETER GithubPageUri
    The github project url to inject into help docs

.PARAMETER HelpDocsPath
    The folder the markdown docs are written to

    Default value: the docs folder of the repository

.PARAMETER ModulePath
    The module manifest to document

    Default value: the source module of the repository

.EXAMPLE
    .\Invoke-HelpContent.ps1

    Updates the markdown docs (docs\site), the home page, & the tracking page

.EXAMPLE
    .\Invoke-HelpContent.ps1 -Verbose

    Updates the markdown docs & shows the progress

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

#Region  [ Parameters ]

[CmdletBinding(SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory=$false)]
        [ValidateNotNullOrEmpty()]
        [string]$ModuleName = 'Celerium.GitHub',

        [Parameter(Mandatory=$false)]
        [ValidateNotNullOrEmpty()]
        [string]$GithubPageUri = "https://celerium.github.io/Celerium.GitHub",

        [Parameter(Mandatory=$false)]
        [string]$HelpDocsPath,

        [Parameter(Mandatory=$false)]
        [string]$ModulePath
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm) - [ $($PSCmdlet.ParameterSetName) ]"
Write-Verbose ''

#Region     [ Prerequisites ]

$StartDate = Get-Date

#EndRegion  [ Prerequisites ]

#Region  [ Update Help ]

try {

    $RootPath = Split-Path -Path $PSScriptRoot -Parent

    if (-not $HelpDocsPath) { $HelpDocsPath = Join-Path -Path $RootPath -ChildPath 'docs' }

    . (Join-Path -Path $PSScriptRoot -ChildPath 'Update-HelpContent.ps1')

    $Parameters = @{
        ModuleName      = $ModuleName
        HelpDocsPath    = $HelpDocsPath
        CsvFilePath     = Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'docs') -ChildPath 'endpoints.csv'
        GithubPageUri   = $GithubPageUri
        Verbose         = $VerbosePreference -eq 'Continue'
    }
    if ($ModulePath) { $Parameters.ModulePath = $ModulePath }

    if ($PSCmdlet.ShouldProcess($HelpDocsPath, 'Update the markdown help content')) {
        Update-HelpContent @Parameters
    }

}
catch {
    Write-Error $_
    exit 1
}

#EndRegion  [ Update Help ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)
