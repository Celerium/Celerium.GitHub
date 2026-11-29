function Remove-GitHubAppRevokeInstallationAccessToken {
<#
    .SYNOPSIS
        Revoke an installation access token

    .DESCRIPTION
        The Remove-GitHubAppRevokeInstallationAccessToken cmdlet invokes the DELETE method of the /installation/token endpoint (Revoke an installation access token)

        Revokes the installation token you're using to authenticate as an installation and access this endpoint.

        Once an installation token is revoked, the token is invalidated and cannot be used. Other endpoints that require the revoked installation token must have a new installation token to work. You can create a new token using the "Create an installation access token for an app (https://docs.github.com/rest/apps/apps#create-an-installation-access-token-for-an-app)" endpoint.

        Endpoint: DELETE /installation/token
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubAppRevokeInstallationAccessToken

        Invokes DELETE /installation/token

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/revoke-installation-access-token
        Category: apps / installations

    .LINK
        https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#revoke-an-installation-access-token
        https://celerium.github.io/Celerium.GitHub/site/Apps/Remove-GitHubAppRevokeInstallationAccessToken.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveAppRevokeInstallationAccessToken')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/installation/token'
            OperationId = 'apps/revoke-installation-access-token'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Revoke an installation access token')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
