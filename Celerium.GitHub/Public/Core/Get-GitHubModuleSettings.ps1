function Get-GitHubModuleSettings {
<#
    .SYNOPSIS
        Gets the current module settings

    .DESCRIPTION
        The Get-GitHubModuleSettings function returns the settings the module is using right now & the state of
        the saved settings file. The token itself is never returned, use Get-GitHubApiKey for that

    .PARAMETER GitHubConfigPath
        Folder of the settings file

        Defaults to Celerium.GitHub in the user profile folder

    .PARAMETER GitHubConfigFile
        Name of the settings file

        Defaults to config.psd1

    .PARAMETER OpenConfigFile
        Open the settings file in the default editor

    .EXAMPLE
        Get-GitHubModuleSettings

        Returns the current settings

    .EXAMPLE
        Get-GitHubModuleSettings -OpenConfigFile

        Opens the saved settings file

    .NOTES
        Aliases: Get-GHModuleSettings

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Get-GitHubModuleSettings.html
#>

    [CmdletBinding()]
    [Alias('Get-GHModuleSettings')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$GitHubConfigPath = (Join-Path -Path ([System.Environment]::GetFolderPath('UserProfile')) -ChildPath 'Celerium.GitHub'),

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$GitHubConfigFile = 'config.psd1',

        [Parameter(Mandatory = $false)]
        [switch]$OpenConfigFile
    )

    begin {}

    process {

        $ConfigFilePath = Join-Path -Path $GitHubConfigPath -ChildPath $GitHubConfigFile
        $ConfigExists   = Test-Path -Path $ConfigFilePath -PathType Leaf

        if ($OpenConfigFile) {
            if ($ConfigExists) { Invoke-Item -Path $ConfigFilePath }
            else { Write-Warning "No settings file found at [ $ConfigFilePath ]" }
            return
        }

        [pscustomobject]@{
            BaseUri                 = $Script:GitHubModuleBaseUri
            UploadUri               = $Script:GitHubModuleUploadUri
            ApiVersion              = $Script:GitHubModuleApiVersion
            UserAgent               = $Script:GitHubModuleUserAgent
            MaxRetryCount           = $Script:GitHubModuleMaxRetryCount
            MaxRateLimitWaitSeconds = $Script:GitHubModuleMaxRateLimitWaitSeconds
            TimeoutSeconds          = $Script:GitHubModuleTimeoutSeconds
            JsonConversionDepth     = $Script:GitHubModuleJsonConversionDepth
            ApiKeySet               = [bool]$Script:GitHubModuleApiKey
            ConfigFilePath          = $ConfigFilePath
            ConfigFileExists        = $ConfigExists
        }

    }

    end {}

}
