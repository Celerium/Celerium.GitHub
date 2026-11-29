function Get-GitHubInteractionRestrictionsForAuthenticatedUser {
<#
    .SYNOPSIS
        Get interaction restrictions for your public repositories

    .DESCRIPTION
        The Get-GitHubInteractionRestrictionsForAuthenticatedUser cmdlet invokes the GET method of the /user/interaction-limits endpoint (Get interaction restrictions for your public repositories)

        Shows which type of GitHub user can interact with your public repositories and when the restriction expires.

        Endpoint: GET /user/interaction-limits
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubInteractionRestrictionsForAuthenticatedUser

        Invokes GET /user/interaction-limits

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/get-restrictions-for-authenticated-user
        Category: interactions / user
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#get-interaction-restrictions-for-your-public-repositories
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionRestrictionsForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHInteractionRestrictionsForAuthenticatedUser')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/interaction-limits'
            OperationId = 'interactions/get-restrictions-for-authenticated-user'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
