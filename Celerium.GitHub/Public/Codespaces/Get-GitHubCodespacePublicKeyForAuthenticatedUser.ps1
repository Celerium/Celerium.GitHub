function Get-GitHubCodespacePublicKeyForAuthenticatedUser {
<#
    .SYNOPSIS
        Get public key for the authenticated user

    .DESCRIPTION
        The Get-GitHubCodespacePublicKeyForAuthenticatedUser cmdlet invokes the GET method of the /user/codespaces/secrets/public-key endpoint (Get public key for the authenticated user)

        Gets your public key, which you need to encrypt secrets. You need to encrypt a secret before you can create or update secrets.

        The authenticated user must have Codespaces access to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' or 'codespace:secrets' scope to use this endpoint.

        Endpoint: GET /user/codespaces/secrets/public-key
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodespacePublicKeyForAuthenticatedUser

        Invokes GET /user/codespaces/secrets/public-key

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/get-public-key-for-authenticated-user
        Category: codespaces / secrets
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/secrets?apiVersion=2026-03-10#get-public-key-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespacePublicKeyForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodespacePublicKeyForAuthenticatedUser')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/codespaces/secrets/public-key'
            OperationId = 'codespaces/get-public-key-for-authenticated-user'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
