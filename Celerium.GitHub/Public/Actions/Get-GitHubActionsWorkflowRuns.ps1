function Get-GitHubActionsWorkflowRuns {
<#
    .SYNOPSIS
        List workflow runs for a workflow

    .DESCRIPTION
        The Get-GitHubActionsWorkflowRuns cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/workflows/{workflow_id}/runs endpoint (List workflow runs for a workflow)

        List all workflow runs for a workflow. You can replace 'workflow_id' with the workflow file name. For example, you could use 'main.yaml'. You can use parameters to narrow the list of results. For more information about using parameters, see Parameters (https://docs.github.com/rest/guides/getting-started-with-the-rest-api#parameters).

        Anyone with read access to the repository can use this endpoint

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

        This endpoint will return up to 1,000 results for each search when using the following parameters: 'actor', 'branch', 'check_suite_id', 'created', 'event', 'head_sha', 'status'.

        Endpoint: GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}/runs
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER WorkflowId
        The ID of the workflow. You can also pass the workflow file name as a string.

        Path parameter [ workflow_id ]

    .PARAMETER Actor
        Returns someone's workflow runs. Use the login for the user who created the 'push' associated with the check suite or workflow run.

        Query parameter [ actor ]

    .PARAMETER Branch
        Returns workflow runs associated with a branch. Use the name of the branch of the 'push'.

        Query parameter [ branch ]

    .PARAMETER QueryEvent
        Returns workflow run triggered by the event you specify. For example, 'push', 'pull_request' or 'issue'. For more information, see "Events that trigger workflows (https://docs.github.com/actions/automating-your-workflow-with-github-actions/events-that-trigger-workflows)."

        Query parameter [ event ]

    .PARAMETER Status
        Returns workflow runs with the check run 'status' or 'conclusion' that you specify. For example, a conclusion can be 'success' or a status can be 'in_progress'. Only GitHub Actions can set a status of 'waiting', 'pending', or 'requested'.

        Query parameter [ status ]

        Allowed values:
        'completed', 'action_required', 'cancelled', 'failure', 'neutral', 'skipped', 'stale', 'success', 'timed_out', 'in_progress', 'queued', 'requested', 'waiting', 'pending'

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER Created
        Returns workflow runs created within the given date-time range. For more information on the syntax, see "Understanding the search syntax (https://docs.github.com/search-github/getting-started-with-searching-on-github/understanding-the-search-syntax#query-for-dates)."

        Query parameter [ created ]

    .PARAMETER ExcludePullRequests
        If 'true' pull requests are omitted from the response (empty array).

        Query parameter [ exclude_pull_requests ]

    .PARAMETER CheckSuiteId
        Returns workflow runs with the 'check_suite_id' that you specify.

        Query parameter [ check_suite_id ]

    .PARAMETER HeadSha
        Only returns workflow runs that are associated with the specified 'head_sha'.

        Query parameter [ head_sha ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsWorkflowRuns -Owner 'octocat' -Repo 'Hello-World' -WorkflowId @{ key = 'value' }

        Invokes GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}/runs

    .EXAMPLE
        Get-GitHubActionsWorkflowRuns -Owner 'octocat' -Repo 'Hello-World' -WorkflowId @{ key = 'value' } -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/list-workflow-runs
        Category: actions / workflow-runs

    .LINK
        https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#list-workflow-runs-for-a-workflow
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflowRuns.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsWorkflowRuns')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [object]$WorkflowId,

        [string]$Actor,

        [string]$Branch,

        [string]$QueryEvent,

        [ValidateSet('completed', 'action_required', 'cancelled', 'failure', 'neutral', 'skipped', 'stale', 'success', 'timed_out', 'in_progress', 'queued', 'requested', 'waiting', 'pending')]
        [string]$Status,

        [long]$PerPage,

        [long]$Page,

        [datetime]$Created,

        [switch]$ExcludePullRequests,

        [long]$CheckSuiteId,

        [string]$HeadSha,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; WorkflowId = 'workflow_id' }
        $QueryMap = @{ Actor = 'actor'; Branch = 'branch'; QueryEvent = 'event'; Status = 'status'; PerPage = 'per_page'; Page = 'page'; Created = 'created'; ExcludePullRequests = 'exclude_pull_requests'; CheckSuiteId = 'check_suite_id'; HeadSha = 'head_sha' }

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
            Path        = '/repos/{owner}/{repo}/actions/workflows/{workflow_id}/runs'
            OperationId = 'actions/list-workflow-runs'
            PathParameters = $PathValues
            PaginationProperty = 'workflow_runs'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
