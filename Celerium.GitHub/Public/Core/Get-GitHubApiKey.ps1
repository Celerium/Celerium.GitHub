function Get-GitHubApiKey {
<#
    .SYNOPSIS
        Gets the stored GitHub token

    .DESCRIPTION
        The Get-GitHubApiKey function returns the token stored with Add-GitHubApiKey (or imported from the saved
        settings file). By default the token is returned as a SecureString

        Tokens that come from $env:GITHUB_TOKEN or $env:GH_TOKEN are not returned by this function

    .PARAMETER AsPlainText
        Decrypt & return the token as plain text

    .EXAMPLE
        Get-GitHubApiKey

        Returns the token as a SecureString

    .EXAMPLE
        Get-GitHubApiKey -AsPlainText

        Returns the token as plain text

    .NOTES
        Aliases: Get-GHApiKey

        A warning is written when no token is stored

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Get-GitHubApiKey.html
#>

    [CmdletBinding()]
    [Alias('Get-GHApiKey')]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$AsPlainText
    )

    begin {}

    process {

        if (-not $Script:GitHubModuleApiKey) {
            Write-Warning 'The GitHub token is not set. Run Add-GitHubApiKey to set it (or set $env:GITHUB_TOKEN)'
            return
        }

        if ($AsPlainText) {
            $Pointer = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($Script:GitHubModuleApiKey)
            try     { [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($Pointer) }
            finally { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($Pointer) }
        }
        else {
            $Script:GitHubModuleApiKey
        }

    }

    end {}

}
