function Get-GitHubUserAuthenticated {
<#
    .SYNOPSIS
        Get the authenticated user

    .DESCRIPTION
        The Get-GitHubUserAuthenticated cmdlet invokes the GET method of the /user endpoint (Get the authenticated user)

        OAuth app tokens and personal access tokens (classic) need the 'read:user' scope, or the broader 'user' scope, for this endpoint to return the private user response. The private user response includes additional fields such as 'private_gists', 'total_private_repos', 'owned_private_repos', 'disk_usage', 'collaborators', and 'two_factor_authentication'. Tokens without these scopes receive the public user response.

        The private and public user response types are unrelated to the private profile (https://docs.github.com/account-and-profile/concepts/personal-profile#private-profiles) setting. A token without scopes still authenticates as the token's owner, so values subject to private profile visibility, such as 'followers' and 'following', may differ from an unauthenticated response.

        For enterprise-managed users, if their email is unverified, this endpoint will return a placeholder email in the format 'email+shortcode@domain.com' instead of their actual email. This placeholder email may cause issues with some third-party apps (https://github.blog/changelog/2024-08-01-enterprise-managed-user-accounts-now-require-email-verification/). Once the user has verified their email address (https://docs.github.com/account-and-profile/how-tos/email-preferences/verifying-your-email-address), the endpoint will return their real email.

        Endpoint: GET /user
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserAuthenticated

        Invokes GET /user

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/get-authenticated
        Category: users / users
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/users?apiVersion=2026-03-10#get-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserAuthenticated.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserAuthenticated')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user'
            OperationId = 'users/get-authenticated'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
