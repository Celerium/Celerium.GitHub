function Remove-GitHubIssueDependencyBlockedBy {
<#
    .SYNOPSIS
        Remove dependency an issue is blocked by

    .DESCRIPTION
        The Remove-GitHubIssueDependencyBlockedBy cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by/{issue_id} endpoint (Remove dependency an issue is blocked by)

        You can use the REST API to remove a dependency that an issue is blocked by.

        Removing content too quickly using this endpoint may result in secondary rate limiting.
        For more information, see Rate limits for the API (https://docs.github.com/rest/using-the-rest-api/rate-limits-for-the-rest-api#about-secondary-rate-limits)
        and Best practices for using the REST API (https://docs.github.com/rest/guides/best-practices-for-using-the-rest-api).

        This endpoint supports the following custom media types. For more information, see Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types).
        - 'application/vnd.github.raw+json': Returns the raw Markdown body. Response will include 'body'. This is the default if you do not pass a specific media type.
        - 'application/vnd.github.text+json': Returns a text only representation of the Markdown body. Response will include 'body_text'.
        - 'application/vnd.github.html+json': Returns HTML rendered from the body's Markdown. Response will include 'body_html'.
        - 'application/vnd.github.full+json': Returns raw, text, and HTML representations. Response will include 'body', 'body_text', and 'body_html'.

        Endpoint: DELETE /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by/{issue_id}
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

    .PARAMETER IssueId
        The id of the blocking issue to remove as a dependency

        Path parameter [ issue_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubIssueDependencyBlockedBy -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -IssueId 1

        Invokes DELETE /repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by/{issue_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/remove-dependency-blocked-by
        Category: issues / issue-dependencies

    .LINK
        https://docs.github.com/rest/issues/issue-dependencies?apiVersion=2026-03-10#remove-dependency-an-issue-is-blocked-by
        https://celerium.github.io/Celerium.GitHub/site/Issues/Remove-GitHubIssueDependencyBlockedBy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveIssueDependencyBlockedBy')]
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
        [long]$IssueId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number'; IssueId = 'issue_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by/{issue_id}'
            OperationId = 'issues/remove-dependency-blocked-by'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove dependency an issue is blocked by')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
