function Get-GitHubUserIssueFieldsForAuthenticatedUser {
<#
    .SYNOPSIS
        List issue fields

    .DESCRIPTION
        The Get-GitHubUserIssueFieldsForAuthenticatedUser cmdlet invokes the GET method of the /user/issue-fields endpoint (List issue fields)

        Lists all issue fields for the authenticated user. OAuth app tokens and personal access tokens (classic) need the 'read:user' scope to use this endpoint.

        Endpoint: GET /user/issue-fields
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserIssueFieldsForAuthenticatedUser

        Invokes GET /user/issue-fields

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/list-issue-fields-for-authenticated-user
        Category: users / issue-fields
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#list-issue-fields
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserIssueFieldsForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserIssueFieldsForAuthenticatedUser')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/issue-fields'
            OperationId = 'users/list-issue-fields-for-authenticated-user'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
