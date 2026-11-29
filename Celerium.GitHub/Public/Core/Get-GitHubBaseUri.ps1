function Get-GitHubBaseUri {
<#
    .SYNOPSIS
        Gets the base uri of the GitHub API

    .DESCRIPTION
        The Get-GitHubBaseUri function returns the base uri that requests are sent to
        (default https://api.github.com), or the upload uri with -UploadUri

    .PARAMETER UploadUri
        Return the upload uri instead of the base uri

    .EXAMPLE
        Get-GitHubBaseUri

        Returns https://api.github.com unless it was changed

    .EXAMPLE
        Get-GitHubBaseUri -UploadUri

        Returns https://uploads.github.com unless it was changed

    .NOTES
        Aliases: Get-GHBaseUri

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Get-GitHubBaseUri.html
#>

    [CmdletBinding()]
    [Alias('Get-GHBaseUri')]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$UploadUri
    )

    begin {}

    process {

        if ($UploadUri) { $Script:GitHubModuleUploadUri }
        else            { $Script:GitHubModuleBaseUri }

    }

    end {}

}
