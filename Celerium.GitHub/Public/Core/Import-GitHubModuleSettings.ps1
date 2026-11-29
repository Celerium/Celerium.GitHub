function Import-GitHubModuleSettings {
<#
    .SYNOPSIS
        Imports saved module settings & token

    .DESCRIPTION
        The Import-GitHubModuleSettings function reads a settings file created by Export-GitHubModuleSettings &
        applies it to the current session (base uri, upload uri, API version, retry, timeout & JSON settings, token)

        The default settings file is also imported automatically when the module loads. No network calls are made

        A saved token can only be decrypted by the same user on the same machine (Windows DPAPI)

    .PARAMETER GitHubConfigPath
        Folder of the settings file

        Defaults to Celerium.GitHub in the user profile folder

    .PARAMETER GitHubConfigFile
        Name of the settings file

        Defaults to config.psd1

    .EXAMPLE
        Import-GitHubModuleSettings

        Imports ~/Celerium.GitHub/config.psd1

    .EXAMPLE
        Import-GitHubModuleSettings -GitHubConfigPath 'C:\Temp\GitHub' -GitHubConfigFile 'MyConfig.psd1'

        Imports C:\Temp\GitHub\MyConfig.psd1

    .NOTES
        Aliases: Get-GHImportModuleSettings

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Import-GitHubModuleSettings.html
#>

    [CmdletBinding()]
    [Alias('Get-GHImportModuleSettings')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$GitHubConfigPath = (Join-Path -Path ([System.Environment]::GetFolderPath('UserProfile')) -ChildPath 'Celerium.GitHub'),

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$GitHubConfigFile = 'config.psd1'
    )

    begin {}

    process {

        $ConfigFilePath = Join-Path -Path $GitHubConfigPath -ChildPath $GitHubConfigFile

        if (-not (Test-Path -Path $ConfigFilePath -PathType Leaf)) {
            Write-Error -Message "The settings file [ $ConfigFilePath ] was not found. Run Export-GitHubModuleSettings to create it" -Category ObjectNotFound -TargetObject $ConfigFilePath
            return
        }

        Initialize-GitHubModuleState -ConfigFile $ConfigFilePath

        Write-Verbose "The settings were imported from [ $ConfigFilePath ]"

    }

    end {}

}
