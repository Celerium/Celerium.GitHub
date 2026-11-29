function Initialize-GitHubModuleState {
<#
    .SYNOPSIS
        Creates or resets the in-memory module state

    .DESCRIPTION
        The Initialize-GitHubModuleState function creates every module scoped variable used by Celerium.GitHub

        Without parameters all values are set to their defaults & the saved settings file (if one exists) is
        imported. This is called once when the module loads & never uses the network

        -SettingsOnly resets just the tunable settings (api version, retries, timeouts, json depth, user agent)
        -ConfigFile imports a settings file on top of the current state

        This function is intentionally self contained & is called at the bottom of this file so the source
        module & the ModuleBuilder built module initialise the same way

    .PARAMETER SettingsOnly
        Reset only the tunable settings to their defaults

    .PARAMETER SkipConfigImport
        Do not import the default saved settings file

    .PARAMETER ConfigFile
        Full path to a settings file to import on top of the current state

    .EXAMPLE
        Initialize-GitHubModuleState

        Sets every module variable to the default & imports the default settings file if it exists

    .NOTES
        Private function

    .LINK
        https://celerium.github.io/Celerium.GitHub/
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$SettingsOnly,

        [Parameter(Mandatory = $false)]
        [string]$ConfigFile,

        [Parameter(Mandatory = $false)]
        [switch]$SkipConfigImport
    )

    begin {}

    process {

        if ($ConfigFile) {

            if (-not (Test-Path -Path $ConfigFile -PathType Leaf)) {
                Write-Error -Message "The settings file [ $ConfigFile ] was not found" -Category ObjectNotFound
                return
            }

            $Settings = Import-PowerShellDataFile -Path $ConfigFile

            if ($Settings.ContainsKey('BaseUri') -and $Settings['BaseUri'])         { $Script:GitHubModuleBaseUri       = [string]$Settings['BaseUri'] }
            if ($Settings.ContainsKey('UploadUri') -and $Settings['UploadUri'])     { $Script:GitHubModuleUploadUri     = [string]$Settings['UploadUri'] }
            if ($Settings.ContainsKey('ApiVersion') -and $Settings['ApiVersion'])   { $Script:GitHubModuleApiVersion    = [string]$Settings['ApiVersion'] }
            if ($Settings.ContainsKey('UserAgent') -and $Settings['UserAgent'])     { $Script:GitHubModuleUserAgent     = [string]$Settings['UserAgent'] }

            $NumberMap = @{
                MaxRetryCount           = 'GitHubModuleMaxRetryCount'
                MaxRateLimitWaitSeconds = 'GitHubModuleMaxRateLimitWaitSeconds'
                TimeoutSeconds          = 'GitHubModuleTimeoutSeconds'
                JsonConversionDepth     = 'GitHubModuleJsonConversionDepth'
            }
            foreach ($Key in $NumberMap.Keys) {
                if ($Settings.ContainsKey($Key) -and $null -ne $Settings[$Key]) {
                    Set-Variable -Name $NumberMap[$Key] -Value ([int]$Settings[$Key]) -Scope Script
                }
            }

            if ($Settings.ContainsKey('ApiKey') -and $Settings['ApiKey']) {
                try     { $Script:GitHubModuleApiKey = ConvertTo-SecureString -String ([string]$Settings['ApiKey']) -ErrorAction Stop }
                catch   { Write-Warning "The saved API key in [ $ConfigFile ] could not be decrypted (it can only be read by the user & machine that saved it): $($_.Exception.Message)" }
            }

            return
        }

        # Default user agent built from the manifest version (read from the psd1 next to the psm1, no module object exists yet while loading)
        $Version    = 'unknown'
        $SearchPath = $PSScriptRoot
        for ($Depth = 0; $Depth -lt 4 -and $SearchPath; $Depth++) {
            $ManifestPath = Join-Path -Path $SearchPath -ChildPath 'Celerium.GitHub.psd1'
            if (Test-Path -Path $ManifestPath -PathType Leaf) {
                try     { $Version = [string](Import-PowerShellDataFile -Path $ManifestPath).ModuleVersion }
                catch   { $Version = 'unknown' }
                break
            }
            $SearchPath = Split-Path -Path $SearchPath -Parent
        }

        $OperatingSystem = try { ([System.Runtime.InteropServices.RuntimeInformation]::OSDescription).Trim() } catch { [System.Environment]::OSVersion.VersionString }

        $Script:GitHubModuleApiVersion                  = '2026-03-10'
        $Script:GitHubModuleUserAgent                   = "Celerium.GitHub/$Version (PowerShell $($PSVersionTable.PSVersion); $OperatingSystem)"
        $Script:GitHubModuleJsonConversionDepth         = 100
        $Script:GitHubModuleMaxRetryCount               = 3
        $Script:GitHubModuleMaxRateLimitWaitSeconds     = 300
        $Script:GitHubModuleTimeoutSeconds              = 100

        if ($SettingsOnly) { return }

        $Script:GitHubModuleApiKey                      = $null
        $Script:GitHubModuleBaseUri                     = 'https://api.github.com'
        $Script:GitHubModuleUploadUri                   = 'https://uploads.github.com'
        $Script:GitHubModuleLastResponse                = $null
        $Script:GitHubModuleHttpClient                  = $null

        # Saved settings (never fails the import, never uses the network)
        $DefaultConfig = Join-Path -Path (Join-Path -Path ([System.Environment]::GetFolderPath('UserProfile')) -ChildPath 'Celerium.GitHub') -ChildPath 'config.psd1'
        if (-not $SkipConfigImport -and (Test-Path -Path $DefaultConfig -PathType Leaf)) {
            try     { Initialize-GitHubModuleState -ConfigFile $DefaultConfig -ErrorAction Stop }
            catch   { Write-Warning "The saved settings file [ $DefaultConfig ] could not be imported: $($_.Exception.Message)" }
        }

    }

    end {}

}

# Runs when the module loads (source or built)
Initialize-GitHubModuleState
