function Remove-GitHubBaseUri {
<#
    .SYNOPSIS
        Resets the base uri of the GitHub API to the default

    .DESCRIPTION
        The Remove-GitHubBaseUri function resets the base uri to https://api.github.com & the upload uri to
        https://uploads.github.com

    .EXAMPLE
        Remove-GitHubBaseUri

        Resets both uris to the defaults

    .NOTES
        Aliases: Get-GHRemoveBaseUri

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Remove-GitHubBaseUri.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Low')]
    [Alias('Get-GHRemoveBaseUri')]
    param ()

    begin {}

    process {

        if ($PSCmdlet.ShouldProcess('GitHub base uri & upload uri', 'Reset to the defaults')) {
            $Script:GitHubModuleBaseUri     = 'https://api.github.com'
            $Script:GitHubModuleUploadUri   = 'https://uploads.github.com'
        }

    }

    end {}

}
