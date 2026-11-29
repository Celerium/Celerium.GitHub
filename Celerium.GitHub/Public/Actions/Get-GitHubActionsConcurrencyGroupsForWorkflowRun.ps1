function Get-GitHubActionsConcurrencyGroupsForWorkflowRun {
<#
    .SYNOPSIS
        List concurrency groups for a workflow run

    .DESCRIPTION
        The Get-GitHubActionsConcurrencyGroupsForWorkflowRun cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runs/{run_id}/concurrency_groups endpoint (List concurrency groups for a workflow run)

        Lists all concurrency groups associated with a workflow run or its jobs.

        The set of groups is derived from the run's configuration, so a group is
        included even when the run no longer has any items currently holding or
        waiting in it. In that case the 'group_members' array will be empty.
        'total_count' reflects the number of groups the run participates in by
        configuration, not the number with active items.

        This differs from 'GET /repos/{owner}/{repo}/actions/concurrency_groups/{group_name}',
        which returns 404 when a group has no active items. That endpoint reports
        the live state of a group repo-wide, while this endpoint reports the
        groups associated with a specific run by configuration.

        Results are sorted by group name and support cursor-based pagination via
        'before' and 'after'. The 'after' cursor paginates forward only and does
        not emit a 'rel="prev"' Link; use 'before' to page backward from a
        forward page's 'next' cursor.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

        Endpoint: GET /repos/{owner}/{repo}/actions/runs/{run_id}/concurrency_groups
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER RunId
        The unique identifier of the workflow run.

        Path parameter [ run_id ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results before this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results after this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ after ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsConcurrencyGroupsForWorkflowRun -Owner 'octocat' -Repo 'Hello-World' -RunId 1

        Invokes GET /repos/{owner}/{repo}/actions/runs/{run_id}/concurrency_groups

    .EXAMPLE
        Get-GitHubActionsConcurrencyGroupsForWorkflowRun -Owner 'octocat' -Repo 'Hello-World' -RunId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/list-concurrency-groups-for-workflow-run
        Category: actions / concurrency-groups

    .LINK
        https://docs.github.com/rest/actions/concurrency-groups?apiVersion=2026-03-10#list-concurrency-groups-for-a-workflow-run
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsConcurrencyGroupsForWorkflowRun.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsConcurrencyGroupsForWorkflowRun')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RunId,

        [long]$PerPage,

        [string]$Before,

        [string]$After,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RunId = 'run_id' }
        $QueryMap = @{ PerPage = 'per_page'; Before = 'before'; After = 'after' }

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
            Path        = '/repos/{owner}/{repo}/actions/runs/{run_id}/concurrency_groups'
            OperationId = 'actions/list-concurrency-groups-for-workflow-run'
            PathParameters = $PathValues
            PaginationProperty = 'concurrency_groups'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
