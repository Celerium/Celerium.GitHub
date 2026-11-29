<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Install-Prerequisites.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2023-04-1
        EMAIL:   celerium@Celerium.org
        Updated: 2026-11-22

    TODO:

.SYNOPSIS
    Installs or validates the prerequisites needed to build and test Celerium.GitHub.

.DESCRIPTION
    The Install-Prerequisites script installs the exact module versions listed in
    build\Prerequisites.psd1 (the single source of pinned versions) into the CurrentUser scope.
    No administrator rights are needed.

    The script works on Windows PowerShell 5.1, PowerShell 7+, Linux, & macOS.

    Installer selection:
        1. Microsoft.PowerShell.PSResourceGet (Install-PSResource) is used when it is available.
        2. Windows PowerShell 5.1 runners ship PowerShellGet 1.0.0.1 which cannot install some modules.
           In that case the NuGet provider is bootstrapped, PSResourceGet is installed with the old
           PowerShellGet & then used. If that is not possible Install-Module is used as a fallback.

    With -CheckOnly nothing is installed. Every module is validated (present & exact version) and
    clear errors are printed. The exit code is 1 when anything is missing.

.PARAMETER Modules
    Limits the work to one or more modules from Prerequisites.psd1

.PARAMETER ManifestPath
    Path to the prerequisites data file

    Default value: build\Prerequisites.psd1

.PARAMETER CheckOnly
    Validates that the pinned versions are available without installing anything

.PARAMETER Force
    Reinstalls the modules even when the pinned version is already available

.EXAMPLE
    .\Install-Prerequisites.ps1

    Installs the pinned versions of every prerequisite module that is missing

.EXAMPLE
    .\Install-Prerequisites.ps1 -CheckOnly

    Validates the prerequisites and exits with 1 when something is missing

.EXAMPLE
    .\Install-Prerequisites.ps1 -Modules Pester -Force -Verbose

    Reinstalls only the pinned Pester version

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

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingWriteHost', '', Justification = 'Build script that reports to the console')]
[CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string[]]$Modules,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$ManifestPath,

        [Parameter(Mandatory = $false)]
        [switch]$CheckOnly,

        [Parameter(Mandatory = $false)]
        [switch]$Force
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm) - [ $(if ($CheckOnly) { 'CheckOnly' } else { 'Install' }) ]"
Write-Verbose ''

#Region     [ Prerequisites ]

$StartDate = Get-Date

try {

    # $PSScriptRoot is empty in a param block default on Windows PowerShell 5.1
    if (-not $ManifestPath) { $ManifestPath = Join-Path -Path $PSScriptRoot -ChildPath 'Prerequisites.psd1' }

    $Requirements = @((Import-PowerShellDataFile -Path $ManifestPath -ErrorAction Stop).Modules)

    if ($Modules) {
        $Unknown = @($Modules | Where-Object { $_ -notin $Requirements.Name })
        if ($Unknown.Count) { throw "Not defined in [ $ManifestPath ]: $($Unknown -join ', ')" }
        $Requirements = @($Requirements | Where-Object { $_.Name -in $Modules })
    }

}
catch {
    Write-Error $_
    exit 1
}

function Get-InstalledRequirement {
    # Returns the installed module that has exactly the pinned version, or $null
    param ([hashtable]$Requirement)

    Get-Module -Name $Requirement.Name -ListAvailable -Verbose:$false |
        Where-Object { $_.Version -eq [version]$Requirement.RequiredVersion } |
            Select-Object -First 1
}

#EndRegion  [ Prerequisites ]

#Region     [ Check Only ]

if ($CheckOnly) {

    $Results = foreach ($Requirement in $Requirements) {

        $Found      = Get-InstalledRequirement -Requirement $Requirement
        $Available  = @(Get-Module -Name $Requirement.Name -ListAvailable -Verbose:$false | Sort-Object -Property Version -Descending | ForEach-Object { $_.Version.ToString() })

        [pscustomobject]@{
            Name        = $Requirement.Name
            Required    = $Requirement.RequiredVersion
            Installed   = $Available -join ', '
            Status      = if ($Found) { 'OK' } else { 'Missing' }
        }

    }

    Write-Host ($Results | Format-Table -AutoSize | Out-String)

    $Missing = @($Results | Where-Object { $_.Status -ne 'OK' })
    foreach ($Item in $Missing) {
        $Message = if ($Item.Installed) { "Found version(s) [ $($Item.Installed) ] but the pinned version is [ $($Item.Required) ]" } else { 'Not installed' }
        Write-Error "[ $($Item.Name) ] $Message. Run build/Install-Prerequisites.ps1" -ErrorAction Continue
    }

    if ($Missing.Count) { exit 1 }

    Write-Host "All [ $($Results.Count) ] prerequisites are present" -ForegroundColor Green
    return

}

#EndRegion  [ Check Only ]

#Region     [ Package Provider & Installer ]

Write-Verbose " - (1/2) - $(Get-Date -Format MM-dd-HH:mm) - Preparing the module installer"

$UsePSResource = $false

try {

    if ($PSEdition -eq 'Desktop') {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    }

    $PSResourceModule = Get-Module -Name Microsoft.PowerShell.PSResourceGet -ListAvailable -Verbose:$false | Sort-Object -Property Version -Descending | Select-Object -First 1

    # The installer is only needed when something has to be installed
    $Pending = @($Requirements | Where-Object { $Force -or -not (Get-InstalledRequirement -Requirement $_) })

    if ($Pending.Count -and -not $PSResourceModule -and $PSCmdlet.ShouldProcess('Microsoft.PowerShell.PSResourceGet', 'Bootstrap installer')) {

        if ($PSEdition -eq 'Desktop') {
            $NuGet = Get-PackageProvider -ListAvailable -Verbose:$false -ErrorAction SilentlyContinue | Where-Object { $_.Name -eq 'NuGet' -and $_.Version -ge [version]'2.8.5.201' }
            if (-not $NuGet) {
                Write-Verbose " -       - $(Get-Date -Format MM-dd-HH:mm) - Installing the NuGet package provider"
                Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Scope CurrentUser -Force -Verbose:$false > $null
            }
        }

        $Gallery = Get-PSRepository -Name PSGallery -ErrorAction SilentlyContinue
        if ($Gallery -and $Gallery.InstallationPolicy -ne 'Trusted') { Set-PSRepository -Name PSGallery -InstallationPolicy Trusted }

        try {
            Write-Verbose " -       - $(Get-Date -Format MM-dd-HH:mm) - Installing Microsoft.PowerShell.PSResourceGet"
            $BootstrapParams = @{ Name = 'Microsoft.PowerShell.PSResourceGet'; Scope = 'CurrentUser'; Force = $true; ErrorAction = 'Stop'; Verbose = $false }
            if ((Get-Command -Name Install-Module).Parameters.ContainsKey('AllowClobber')) { $BootstrapParams.AllowClobber = $true }
            Install-Module @BootstrapParams
            $PSResourceModule = Get-Module -Name Microsoft.PowerShell.PSResourceGet -ListAvailable -Verbose:$false | Sort-Object -Property Version -Descending | Select-Object -First 1
        }
        catch { Write-Warning "PSResourceGet could not be installed, falling back to Install-Module: $($_.Exception.Message)" }

    }

    if ($PSResourceModule) {
        Import-Module -Name $PSResourceModule.Path -Force -Verbose:$false -ErrorAction Stop
        $UsePSResource = $true
        # The first call creates the repository store of a fresh profile, it can fail once
        try { $null = Get-PSResourceRepository -Name PSGallery -ErrorAction Stop } catch { $null = Get-PSResourceRepository -Name PSGallery -ErrorAction SilentlyContinue }
        Set-PSResourceRepository -Name PSGallery -Trusted -ErrorAction SilentlyContinue
    }

}
catch {
    Write-Error $_
    exit 1
}

#EndRegion  [ Package Provider & Installer ]

Write-Verbose " - (2/2) - $(Get-Date -Format MM-dd-HH:mm) - Installing modules"

#Region     [ Main Code ]

$Failed = @()

foreach ($Requirement in $Requirements) {

    $Installed = Get-InstalledRequirement -Requirement $Requirement

    if ($Installed -and -not $Force) {
        Write-Verbose " -       - $(Get-Date -Format MM-dd-HH:mm) - Already installed [ $($Requirement.Name) | $($Installed.Version) ]"
        continue
    }

    if (-not $PSCmdlet.ShouldProcess("$($Requirement.Name) $($Requirement.RequiredVersion)", 'Install')) { continue }

    Write-Verbose " -       - $(Get-Date -Format MM-dd-HH:mm) - Installing [ $($Requirement.Name) | $($Requirement.RequiredVersion) ]"

    try {

        if ($UsePSResource) {
            Install-PSResource -Name $Requirement.Name -Version $Requirement.RequiredVersion -Repository PSGallery -Scope CurrentUser -TrustRepository -Reinstall:$Force -Quiet -ErrorAction Stop
        }
        else {
            $InstallParams = @{ Name = $Requirement.Name; RequiredVersion = $Requirement.RequiredVersion; Scope = 'CurrentUser'; Force = $true; ErrorAction = 'Stop'; Verbose = $false }
            $InstallCommand = Get-Command -Name Install-Module
            if ($InstallCommand.Parameters.ContainsKey('AllowClobber'))         { $InstallParams.AllowClobber = $true }
            if ($InstallCommand.Parameters.ContainsKey('SkipPublisherCheck'))   { $InstallParams.SkipPublisherCheck = $true }
            Install-Module @InstallParams
        }

        if (-not (Get-InstalledRequirement -Requirement $Requirement)) { throw 'The module was installed but the pinned version was not found afterwards' }

    }
    catch {
        Write-Error "[ $($Requirement.Name) $($Requirement.RequiredVersion) ] $($_.Exception.Message)" -ErrorAction Continue
        $Failed += $Requirement.Name
    }

}

if ($Failed.Count) {
    Write-Error "Failed to install: $($Failed -join ', ')" -ErrorAction Continue
    exit 1
}

#EndRegion  [ Main Code ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)
