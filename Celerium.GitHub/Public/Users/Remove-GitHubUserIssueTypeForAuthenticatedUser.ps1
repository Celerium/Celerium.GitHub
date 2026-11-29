function Remove-GitHubUserIssueTypeForAuthenticatedUser {
<#
    .SYNOPSIS
        Delete an issue type

    .DESCRIPTION
        The Remove-GitHubUserIssueTypeForAuthenticatedUser cmdlet invokes the DELETE method of the /user/issue-types/{issue_type_id} endpoint (Delete an issue type)

        Deletes an issue type for the authenticated user.

        The authenticated user must own the issue type. OAuth app tokens and personal access tokens (classic)
        need the 'user' scope to use this endpoint.

        Endpoint: DELETE /user/issue-types/{issue_type_id}
        API version: 2026-03-10

    .PARAMETER IssueTypeId
        The unique identifier of the issue type.

        Path parameter [ issue_type_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubUserIssueTypeForAuthenticatedUser -IssueTypeId 1

        Invokes DELETE /user/issue-types/{issue_type_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/delete-issue-type-for-authenticated-user
        Category: users / issue-types
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#delete-an-issue-type
        https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserIssueTypeForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveUserIssueTypeForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$IssueTypeId,

        [string]$Accept
    )

    process {

        $PathMap = @{ IssueTypeId = 'issue_type_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/user/issue-types/{issue_type_id}'
            OperationId = 'users/delete-issue-type-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an issue type')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
