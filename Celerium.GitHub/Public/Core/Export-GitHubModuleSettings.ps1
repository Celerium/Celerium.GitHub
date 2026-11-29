function Export-GitHubModuleSettings {
<#
    .SYNOPSIS
        Saves the module settings & token to a file

    .DESCRIPTION
        The Export-GitHubModuleSettings function saves the base uri, upload uri, API version, retry, timeout & JSON
        settings & the stored token (if any) to a PowerShell data file (.psd1)

        The token is stored with ConvertFrom-SecureString. On Windows this uses the Data Protection API (DPAPI), so
        only the same user on the same machine can read it. On Linux & macOS the token is NOT encrypted, protect the
        file or use the GITHUB_TOKEN environment variable instead

        The file is imported automatically when the module loads (default location only) or with
        Import-GitHubModuleSettings

        Default location: ~/Celerium.GitHub/config.psd1

    .PARAMETER GitHubConfigPath
        Folder the settings file is saved in

        Defaults to Celerium.GitHub in the user profile folder

    .PARAMETER GitHubConfigFile
        Name of the settings file

        Defaults to config.psd1

    .EXAMPLE
        Export-GitHubModuleSettings

        Saves the settings to the default location

    .EXAMPLE
        Export-GitHubModuleSettings -GitHubConfigPath 'C:\Temp\GitHub' -GitHubConfigFile 'MyConfig.psd1'

        Saves the settings to C:\Temp\GitHub\MyConfig.psd1

    .NOTES
        Aliases: Get-GHExportModuleSettings

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Export-GitHubModuleSettings.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Low')]
    [Alias('Get-GHExportModuleSettings')]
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
        $OnWindows      = ($PSVersionTable.PSEdition -eq 'Desktop' -or $IsWindows)

        if ($OnWindows) { Write-Verbose 'The token is protected with the Windows Data Protection API (DPAPI)' }
        elseif ($Script:GitHubModuleApiKey) {
            Write-Warning 'DPAPI encryption is only available on Windows. On Linux & macOS the saved token is NOT encrypted. Protect the file or use the GITHUB_TOKEN environment variable instead'
        }

        $Quote = { param([string]$Value) "'" + ($Value -replace "'", "''") + "'" }

        $Lines = New-Object -TypeName System.Collections.Generic.List[string]
        $Lines.Add('@{')
        $Lines.Add('    SchemaVersion           = 1')
        $Lines.Add("    BaseUri                 = $(& $Quote $Script:GitHubModuleBaseUri)")
        $Lines.Add("    UploadUri               = $(& $Quote $Script:GitHubModuleUploadUri)")
        $Lines.Add("    ApiVersion              = $(& $Quote $Script:GitHubModuleApiVersion)")
        $Lines.Add("    UserAgent               = $(& $Quote $Script:GitHubModuleUserAgent)")
        $Lines.Add("    MaxRetryCount           = $([int]$Script:GitHubModuleMaxRetryCount)")
        $Lines.Add("    MaxRateLimitWaitSeconds = $([int]$Script:GitHubModuleMaxRateLimitWaitSeconds)")
        $Lines.Add("    TimeoutSeconds          = $([int]$Script:GitHubModuleTimeoutSeconds)")
        $Lines.Add("    JsonConversionDepth     = $([int]$Script:GitHubModuleJsonConversionDepth)")
        if ($Script:GitHubModuleApiKey) {
            $Lines.Add("    ApiKey                  = $(& $Quote (ConvertFrom-SecureString -SecureString $Script:GitHubModuleApiKey))")
        }
        $Lines.Add('}')

        if ($PSCmdlet.ShouldProcess($ConfigFilePath, 'Save the GitHub module settings')) {

            if (-not (Test-Path -Path $GitHubConfigPath -PathType Container)) {
                $null = New-Item -Path $GitHubConfigPath -ItemType Directory -Force
            }

            Set-Content -Path $ConfigFilePath -Value $Lines.ToArray() -Encoding UTF8 -Force

            Write-Verbose "The settings were saved to [ $ConfigFilePath ]"

        }

    }

    end {}

}
