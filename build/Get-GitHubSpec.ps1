<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Get-GitHubSpec.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-11-21
        EMAIL:   celerium@Celerium.org
        Updated: 2026-11-22

    TODO:

.SYNOPSIS
    Downloads the pinned GitHub REST API OpenAPI description to the docs folder

.DESCRIPTION
    The Get-GitHubSpec.ps1 script downloads the OpenAPI 3 description of the GitHub REST API from the
    github/rest-api-description repository and saves it to the docs folder as:

        docs\api.github.com.<ApiVersion>.json

    The spec is pinned to an API version (default 2026-03-10), the same value the module sends in the
    X-GitHub-Api-Version header. The spec is public, no token is needed or sent

    The download is validated before it is saved: it must be valid JSON, it must be an OpenAPI 3.x
    document & it must have paths. (info.version is the version of the description file itself, not the
    API version, the API version is part of the file name). The script reports what changed compared with the existing
    file (operations added & removed). An existing file that is different is copied to
    build\Archive\<date> before it is replaced, nothing is lost

    After a change run build\New-PublicFunctions.ps1 to regenerate the functions

    The spec is NOT shipped inside the built module, it is only used by the build scripts

.PARAMETER ApiVersion
    The GitHub REST API version of the spec

    Default value: 2026-03-10

.PARAMETER Uri
    Url of the online spec

    Default value: https://raw.githubusercontent.com/github/rest-api-description/refs/heads/main/descriptions/api.github.com/api.github.com.<ApiVersion>.json

.PARAMETER ReferencePath
    Uses a local spec file instead of downloading one, helpful for testing or offline use

.PARAMETER OutputPath
    The folder to save the spec in

    Default value: the docs folder of the repository

.PARAMETER ArchivePath
    The folder where a replaced spec is copied to (in a sub folder named after the date)

    Default value: build\Archive

.EXAMPLE
    .\Get-GitHubSpec.ps1

    Downloads the 2026-03-10 spec & saves it as docs\api.github.com.2026-03-10.json

.EXAMPLE
    .\Get-GitHubSpec.ps1 -ReferencePath .\spec.json -Verbose

    Validates & saves a local copy of the spec & shows the progress

.EXAMPLE
    .\Get-GitHubSpec.ps1 -WhatIf

    Shows what would be saved without writing any files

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
#Requires -Version 7.0

#Region     [ Parameters ]

[CmdletBinding(DefaultParameterSetName = 'Online', SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory = $false)]
        [ValidatePattern('^\d{4}-\d{2}-\d{2}$')]
        [string]$ApiVersion = '2026-03-10',

        [Parameter(Mandatory = $false, ParameterSetName = 'Online')]
        [ValidateNotNullOrEmpty()]
        [string]$Uri,

        [Parameter(Mandatory = $true, ParameterSetName = 'File')]
        [ValidateNotNullOrEmpty()]
        [string]$ReferencePath,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$OutputPath,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$ArchivePath
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$StartDate = Get-Date

#Region     [ Prerequisites ]

$RootPath = Split-Path -Path $PSScriptRoot -Parent
if (-not $OutputPath) { $OutputPath = Join-Path -Path $RootPath -ChildPath 'docs' }
if (-not $ArchivePath) { $ArchivePath = Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'build') -ChildPath 'Archive' }
if (-not $Uri)        { $Uri = "https://raw.githubusercontent.com/github/rest-api-description/refs/heads/main/descriptions/api.github.com/api.github.com.$ApiVersion.json" }

$FileName   = "api.github.com.$ApiVersion.json"
$TargetPath = Join-Path -Path $OutputPath -ChildPath $FileName
$TempPath   = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath "$FileName.$([guid]::NewGuid().ToString('N')).tmp"

function Get-SpecOperation {
    # Returns 'METHOD /path' for every operation of an OpenAPI document
    param ([Parameter(Mandatory = $true)] [object]$Spec)

    foreach ($PathItem in $Spec.paths.PSObject.Properties) {
        foreach ($Method in 'get', 'put', 'post', 'delete', 'options', 'head', 'patch', 'trace') {
            if ($PathItem.Value.PSObject.Properties.Name -contains $Method) { "$($Method.ToUpper()) $($PathItem.Name)" }
        }
    }
}

#EndRegion  [ Prerequisites ]

#Region     [ Main Code ]

try {

    # (1/4) Get the content
    if ($PSCmdlet.ParameterSetName -eq 'File') {
        if (-not (Test-Path -Path $ReferencePath -PathType Leaf)) { throw "The reference file [ $ReferencePath ] was not found" }
        Copy-Item -Path $ReferencePath -Destination $TempPath -Force -WhatIf:$false
    }
    else {
        Write-Verbose " - (1/4) - $(Get-Date -Format MM-dd-HH:mm) - Downloading [ $Uri ]"
        Invoke-WebRequest -Uri $Uri -OutFile $TempPath -Headers @{ 'User-Agent' = 'Celerium.GitHub-build' } -MaximumRetryCount 3 -RetryIntervalSec 5 -ErrorAction Stop
    }

    # (2/4) Validate
    Write-Verbose " - (2/4) - $(Get-Date -Format MM-dd-HH:mm) - Validating the spec"

    $NewText = [System.IO.File]::ReadAllText($TempPath)
    try     { $NewSpec = $NewText | ConvertFrom-Json -Depth 100 -ErrorAction Stop }
    catch   { throw "The spec is not valid JSON: $($_.Exception.Message)" }

    if (-not $NewSpec.openapi -or $NewSpec.openapi -notmatch '^3\.') { throw "The spec is not an OpenAPI 3.x document (openapi = [ $($NewSpec.openapi) ])" }
    if (-not $NewSpec.paths -or -not @($NewSpec.paths.PSObject.Properties).Count) { throw 'The spec has no paths' }

    $NewOperations = @(Get-SpecOperation -Spec $NewSpec)

    # (3/4) Compare with the existing file
    Write-Verbose " - (3/4) - $(Get-Date -Format MM-dd-HH:mm) - Comparing with [ $TargetPath ]"

    $Status     = 'New'
    $Added      = @()
    $Removed    = @()

    if (Test-Path -Path $TargetPath -PathType Leaf) {

        if ((Get-FileHash -Path $TargetPath -Algorithm SHA256).Hash -eq (Get-FileHash -Path $TempPath -Algorithm SHA256).Hash) {
            $Status = 'Unchanged'
        }
        else {
            $Status     = 'Replaced'
            $OldSpec    = [System.IO.File]::ReadAllText($TargetPath) | ConvertFrom-Json -Depth 100
            $OldOperations = @(Get-SpecOperation -Spec $OldSpec)
            $Added      = @($NewOperations | Where-Object { $_ -notin $OldOperations })
            $Removed    = @($OldOperations | Where-Object { $_ -notin $NewOperations })
        }

    }

    # (4/4) Save
    Write-Verbose " - (4/4) - $(Get-Date -Format MM-dd-HH:mm) - Status [ $Status ]"

    if ($Status -ne 'Unchanged' -and $PSCmdlet.ShouldProcess($TargetPath, "Save the $ApiVersion spec ($Status)")) {

        if ($Status -eq 'Replaced') {
            $ArchiveFolder = Join-Path -Path $ArchivePath -ChildPath (Get-Date -Format yyyy-MM-dd-HHmmss)
            New-Item -Path $ArchiveFolder -ItemType Directory -Force > $null
            Copy-Item -Path $TargetPath -Destination (Join-Path -Path $ArchiveFolder -ChildPath $FileName)
            Write-Verbose "The previous spec was copied to [ $ArchiveFolder ]"
        }

        if (-not (Test-Path -Path $OutputPath -PathType Container)) { New-Item -Path $OutputPath -ItemType Directory -Force > $null }
        Copy-Item -Path $TempPath -Destination $TargetPath -Force

    }

    [pscustomobject]@{
        Status      = $Status
        Path        = $TargetPath
        OpenApi     = [string]$NewSpec.openapi
        ApiVersion  = $ApiVersion
        Paths       = @($NewSpec.paths.PSObject.Properties).Count
        Operations  = $NewOperations.Count
        Added       = $Added
        Removed     = $Removed
    }

}
catch {
    Write-Error $_
    exit 1
}
finally {
    if (Test-Path -Path $TempPath) { Remove-Item -Path $TempPath -Force -ErrorAction SilentlyContinue -WhatIf:$false }
}

#EndRegion  [ Main Code ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)
