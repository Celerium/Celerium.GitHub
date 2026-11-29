function Remove-GitHubIssueFieldValue {
<#
    .SYNOPSIS
        Delete an issue field value from an issue

    .DESCRIPTION
        The Remove-GitHubIssueFieldValue cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values/{issue_field_id} endpoint (Delete an issue field value from an issue)

        Remove a specific custom field value from an issue.

        Only users with push access to the repository can delete issue field values. If you don't have the proper permissions, you'll receive a '403 Forbidden' response.

        If the specified field does not have a value set on the issue, this operation will return a '404' error.

        This endpoint triggers notifications (https://docs.github.com/github/managing-subscriptions-and-notifications-on-github/about-notifications). Creating content too quickly using this endpoint may result in secondary rate limiting. For more information, see "Rate limits for the API (https://docs.github.com/rest/using-the-rest-api/rate-limits-for-the-rest-api#about-secondary-rate-limits)"
        and "Best practices for using the REST API (https://docs.github.com/rest/guides/best-practices-for-using-the-rest-api)."

        Endpoint: DELETE /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values/{issue_field_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER IssueNumber
        The number that identifies the issue.

        Path parameter [ issue_number ]

    .PARAMETER IssueFieldId
        The unique identifier of the issue field.

        Path parameter [ issue_field_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubIssueFieldValue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -IssueFieldId 1

        Invokes DELETE /repos/{owner}/{repo}/issues/{issue_number}/issue-field-values/{issue_field_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/delete-issue-field-value
        Category: issues / issue-field-values

    .LINK
        https://docs.github.com/rest/issues/issue-field-values?apiVersion=2026-03-10#delete-an-issue-field-value-from-an-issue
        https://celerium.github.io/Celerium.GitHub/site/Issues/Remove-GitHubIssueFieldValue.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveIssueFieldValue')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$IssueFieldId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number'; IssueFieldId = 'issue_field_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/issue-field-values/{issue_field_id}'
            OperationId = 'issues/delete-issue-field-value'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an issue field value from an issue')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
