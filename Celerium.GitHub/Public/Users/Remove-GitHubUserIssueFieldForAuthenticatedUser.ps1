function Remove-GitHubUserIssueFieldForAuthenticatedUser {
<#
    .SYNOPSIS
        Delete an issue field

    .DESCRIPTION
        The Remove-GitHubUserIssueFieldForAuthenticatedUser cmdlet invokes the DELETE method of the /user/issue-fields/{issue_field_id} endpoint (Delete an issue field)

        Deletes an issue field for the authenticated user.

        The authenticated user must own the issue field. OAuth app tokens and personal access tokens (classic)
        need the 'user' scope to use this endpoint.

        Endpoint: DELETE /user/issue-fields/{issue_field_id}
        API version: 2026-03-10

    .PARAMETER IssueFieldId
        The unique identifier of the issue field.

        Path parameter [ issue_field_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubUserIssueFieldForAuthenticatedUser -IssueFieldId 1

        Invokes DELETE /user/issue-fields/{issue_field_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/delete-issue-field-for-authenticated-user
        Category: users / issue-fields
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#delete-an-issue-field
        https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserIssueFieldForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveUserIssueFieldForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$IssueFieldId,

        [string]$Accept
    )

    process {

        $PathMap = @{ IssueFieldId = 'issue_field_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/user/issue-fields/{issue_field_id}'
            OperationId = 'users/delete-issue-field-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an issue field')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
