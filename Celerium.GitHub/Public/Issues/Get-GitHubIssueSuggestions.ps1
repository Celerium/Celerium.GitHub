function Get-GitHubIssueSuggestions {
<#
    .SYNOPSIS
        List issue suggestions

    .DESCRIPTION
        The Get-GitHubIssueSuggestions cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/{issue_number}/suggestions endpoint (List issue suggestions)

        Lists the suggestions on an issue. A suggestion is an agent-proposed change to an issue's type, labels, fields, assignees, or closed state that a maintainer can approve or dismiss.

        By default only pending suggestions are returned. Use 'state=all' to return suggestions in every state, or 'state=<state>' to filter to a single state. Use 'action=<action>' to return only suggestions for a specific change.

        This endpoint is only available while the issue suggestions feature is enabled for the repository, and only supports issues, not pull requests.

        Requires triage access to the repository.

        Endpoint: GET /repos/{owner}/{repo}/issues/{issue_number}/suggestions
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

    .PARAMETER State
        Filter suggestions by their state.

        Query parameter [ state ]

        Default value: pending

        Allowed values:
        'pending', 'applied', 'approved', 'dismissed', 'replaced', 'invalidated', 'all'

    .PARAMETER Action
        Filter suggestions by the change they propose.

        Query parameter [ action ]

        Allowed values:
        'set_type', 'add_label', 'add_field', 'add_assignee', 'close_issue'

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
        Get-GitHubIssueSuggestions -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1

        Invokes GET /repos/{owner}/{repo}/issues/{issue_number}/suggestions

    .EXAMPLE
        Get-GitHubIssueSuggestions -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/list-suggestions
        Category: issues / issues

    .LINK
        https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-issue-suggestions
        https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueSuggestions.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHIssueSuggestions')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [ValidateSet('pending', 'applied', 'approved', 'dismissed', 'replaced', 'invalidated', 'all')]
        [string]$State,

        [ValidateSet('set_type', 'add_label', 'add_field', 'add_assignee', 'close_issue')]
        [string]$Action,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number' }
        $QueryMap = @{ State = 'state'; Action = 'action'; PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/suggestions'
            OperationId = 'issues/list-suggestions'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
