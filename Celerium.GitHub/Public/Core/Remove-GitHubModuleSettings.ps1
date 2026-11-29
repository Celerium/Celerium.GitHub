function Remove-GitHubModuleSettings {
<#
    .SYNOPSIS
        Removes the saved module settings file

    .DESCRIPTION
        The Remove-GitHubModuleSettings function deletes the settings file created by Export-GitHubModuleSettings

        With -AndVariables the in-memory state (token, base uri & every setting) is reset to the defaults as well

    .PARAMETER GitHubConfigPath
        Folder of the settings file

        Defaults to Celerium.GitHub in the user profile folder

    .PARAMETER GitHubConfigFile
        Name of the settings file

        Defaults to config.psd1

    .PARAMETER AndVariables
        Also reset the in-memory token, uris & settings

    .EXAMPLE
        Remove-GitHubModuleSettings

        Deletes the default settings file

    .EXAMPLE
        Remove-GitHubModuleSettings -AndVariables

        Deletes the default settings file & resets the session to the defaults

    .NOTES
        Aliases: Get-GHRemoveModuleSettings

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Remove-GitHubModuleSettings.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
    [Alias('Get-GHRemoveModuleSettings')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$GitHubConfigPath = (Join-Path -Path ([System.Environment]::GetFolderPath('UserProfile')) -ChildPath 'Celerium.GitHub'),

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$GitHubConfigFile = 'config.psd1',

        [Parameter(Mandatory = $false)]
        [switch]$AndVariables
    )

    begin {}

    process {

        $ConfigFilePath = Join-Path -Path $GitHubConfigPath -ChildPath $GitHubConfigFile

        if (Test-Path -Path $ConfigFilePath -PathType Leaf) {
            if ($PSCmdlet.ShouldProcess($ConfigFilePath, 'Remove the GitHub module settings file')) {
                Remove-Item -Path $ConfigFilePath -Force
                Write-Verbose "Removed [ $ConfigFilePath ]"
            }
        }
        else {
            Write-Verbose "No settings file found at [ $ConfigFilePath ]"
        }

        if ($AndVariables -and $PSCmdlet.ShouldProcess('GitHub module variables', 'Reset to the defaults')) {
            Initialize-GitHubModuleState -SkipConfigImport
        }

    }

    end {}

}
