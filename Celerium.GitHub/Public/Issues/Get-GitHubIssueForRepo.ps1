function Get-GitHubIssueForRepo {
<#
    .SYNOPSIS
        List repository issues

    .DESCRIPTION
        The Get-GitHubIssueForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues endpoint (List repository issues)

        List issues in a repository. Only open issues will be listed.
        [!NOTE]
        GitHub's REST API considers every pull request an issue, but not every issue is a pull request. For this reason, "Issues" endpoints may return both issues and pull requests in the response. You can identify pull requests by the 'pull_request' key. Be aware that the 'id' of a pull request returned from "Issues" endpoints will be an _issue id_. To find out the pull request id, use the "List pull requests (https://docs.github.com/rest/pulls/pulls#list-pull-requests)" endpoint.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw markdown body. Response will include 'body'. This is the default if you do not pass any specific media type.
        - 'application/vnd.github.text+json': Returns a text only representation of the markdown body. Response will include 'body_text'.
        - 'application/vnd.github.html+json': Returns HTML rendered from the body's markdown. Response will include 'body_html'.
        - 'application/vnd.github.full+json': Returns raw, text, and HTML representations. Response will include 'body', 'body_text', and 'body_html'.

        Endpoint: GET /repos/{owner}/{repo}/issues
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Milestone
        If an 'integer' is passed, it should refer to a milestone by its 'number' field. If the string '*' is passed, issues with any milestone are accepted. If the string 'none' is passed, issues without milestones are returned.

        Query parameter [ milestone ]

    .PARAMETER State
        Indicates the state of the issues to return.

        Query parameter [ state ]

        Default value: open

        Allowed values:
        'open', 'closed', 'all'

    .PARAMETER Assignee
        Can be the name of a user. Pass in 'none' for issues with no assigned user, and '*' for issues assigned to any user.

        Query parameter [ assignee ]

    .PARAMETER Type
        Can be the name of an issue type. If the string '*' is passed, issues with any type are accepted. If the string 'none' is passed, issues without type are returned.

        Query parameter [ type ]

    .PARAMETER Creator
        The user that created the issue.

        Query parameter [ creator ]

    .PARAMETER Mentioned
        A user that's mentioned in the issue.

        Query parameter [ mentioned ]

    .PARAMETER IssueFieldValues
        A comma-separated list of issue field filters in 'field_slug:value' format.
        Only issues matching all specified field values are returned.
        Requires issue fields to be enabled for the repository. Supports both
        user-owned and organization-owned repositories. Field availability depends
        on the owner's issue field visibility settings and the caller's access.
        For example, 'priority:Urgent,severity:High' filters
        issues where the 'priority' field is 'Urgent' AND the 'severity' field is
        'High'.

        Query parameter [ issue_field_values ]

    .PARAMETER Labels
        A list of comma separated label names. Example: 'bug,ui,@high'

        Query parameter [ labels ]

    .PARAMETER Sort
        What to sort results by.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated', 'comments'

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER Since
        Only show results that were last updated after the given time. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ since ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubIssueForRepo -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/issues

    .EXAMPLE
        Get-GitHubIssueForRepo -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/list-for-repo
        Category: issues / issues

    .LINK
        https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-repository-issues
        https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueForRepo.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHIssueForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Milestone,

        [ValidateSet('open', 'closed', 'all')]
        [string]$State,

        [string]$Assignee,

        [string]$Type,

        [string]$Creator,

        [string]$Mentioned,

        [string]$IssueFieldValues,

        [string]$Labels,

        [ValidateSet('created', 'updated', 'comments')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [datetime]$Since,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Milestone = 'milestone'; State = 'state'; Assignee = 'assignee'; Type = 'type'; Creator = 'creator'; Mentioned = 'mentioned'; IssueFieldValues = 'issue_field_values'; Labels = 'labels'; Sort = 'sort'; Direction = 'direction'; Since = 'since'; PerPage = 'per_page'; Page = 'page' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/issues'
            OperationId = 'issues/list-for-repo'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
