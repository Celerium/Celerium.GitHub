function Get-GitHubUserIssueTypesForAuthenticatedUser {
<#
    .SYNOPSIS
        List issue types

    .DESCRIPTION
        The Get-GitHubUserIssueTypesForAuthenticatedUser cmdlet invokes the GET method of the /user/issue-types endpoint (List issue types)

        Lists all issue types for the authenticated user. OAuth app tokens and personal access tokens (classic) need the 'read:user' scope to use this endpoint.

        Endpoint: GET /user/issue-types
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserIssueTypesForAuthenticatedUser

        Invokes GET /user/issue-types

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/list-issue-types-for-authenticated-user
        Category: users / issue-types
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#list-issue-types
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserIssueTypesForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserIssueTypesForAuthenticatedUser')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/issue-types'
            OperationId = 'users/list-issue-types-for-authenticated-user'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
