<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Publish-CeleriumModule.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2023-09-11
        EMAIL:   celerium@celerium.org
        Updated: 2026-11-22

    TODO:

.SYNOPSIS
    Publishes a PowerShell module to the PowerShell Gallery

.DESCRIPTION
    The Publish-CeleriumModule script publishes a PowerShell module
    to the PowerShell Gallery

.PARAMETER ModuleName
    The name of the module to publish

    Default value: Celerium.GitHub

.PARAMETER Version
    The build version to publish

.PARAMETER NuGetApiKey
    The PowerShell Gallery NuGetApiKey with permissions to
    publish modules

.EXAMPLE
    .\Publish-CeleriumModule.ps1 -Version 2.0.0 -NuGetApiKey $env:PSGALLERY_API_KEY -WhatIf -Verbose

    Shows what will happen if a module is pushed to the PowerShell Gallery

.EXAMPLE
    .\Publish-CeleriumModule.ps1 -Version 2.0.0 -NuGetApiKey $env:PSGALLERY_API_KEY -Verbose

    Publishes a PowerShell module to the PowerShell Gallery

.INPUTS
    N/A

.OUTPUTS
    N/A

.LINK
    https://celerium.org

#>

[CmdletBinding(SupportsShouldProcess)]
param (
    [Parameter(Mandatory=$false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.GitHub',

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string]$NuGetApiKey

)

begin {

    $RootPath = Split-Path -Path $PSScriptRoot -Parent

    $ModulePath = Join-Path -Path (Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'build') -ChildPath $ModuleName) -ChildPath $Version
    $ModulePsd1 = Join-Path -Path $ModulePath -ChildPath "$ModuleName.psd1"

}

process {

    try {

        if (-not (Test-Path -Path $ModulePsd1 -PathType Leaf)) {
            throw "The built module [ $ModulePsd1 ] was not found, run build\Invoke-ModuleBuild.ps1 -Version $Version"
        }

        $Manifest = Test-ModuleManifest -Path $ModulePsd1 -ErrorAction Stop

        if ($Manifest.Version -ne [version]$Version) {
            throw "The manifest version [ $($Manifest.Version) ] does not match the requested version [ $Version ]"
        }

        if ($PSCmdlet.ShouldProcess("$ModuleName $Version", 'Publish to the PowerShell Gallery')) {

            # PSResourceGet is preferred, PowerShellGet is the fallback for Windows PowerShell 5.1 runners
            if (Get-Command -Name Publish-PSResource -ErrorAction SilentlyContinue) {
                Publish-PSResource -Path $ModulePath -ApiKey $NuGetApiKey -Repository PSGallery -ErrorAction Stop
            }
            else {
                Publish-Module -Path $ModulePath -NuGetApiKey $NuGetApiKey -ErrorAction Stop
            }

        }

    }
    catch {
        Write-Error $_
        exit 1
    }

}
