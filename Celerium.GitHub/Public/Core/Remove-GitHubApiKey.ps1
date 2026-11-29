function Remove-GitHubApiKey {
<#
    .SYNOPSIS
        Removes the stored GitHub token

    .DESCRIPTION
        The Remove-GitHubApiKey function clears the token stored in memory. It does not change the saved settings
        file or the GITHUB_TOKEN / GH_TOKEN environment variables

    .EXAMPLE
        Remove-GitHubApiKey

        Removes the stored token

    .EXAMPLE
        Remove-GitHubApiKey -WhatIf

        Shows what would happen without removing the token

    .NOTES
        Aliases: Get-GHRemoveApiKey

    .LINK
        https://celerium.github.io/Celerium.GitHub/site/Core/Remove-GitHubApiKey.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
    [Alias('Get-GHRemoveApiKey')]
    param ()

    begin {}

    process {

        if (-not $Script:GitHubModuleApiKey) {
            Write-Warning 'The GitHub token is not set'
            return
        }

        if ($PSCmdlet.ShouldProcess('GitHub API token', 'Remove')) {
            $Script:GitHubModuleApiKey.Dispose()
            $Script:GitHubModuleApiKey = $null
            Write-Verbose 'The GitHub token was removed'
        }

    }

    end {}

}
