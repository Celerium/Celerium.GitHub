function Get-GitHubActionsJobsForWorkflowRunAttempt {
<#
    .SYNOPSIS
        List jobs for a workflow run attempt

    .DESCRIPTION
        The Get-GitHubActionsJobsForWorkflowRunAttempt cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/jobs endpoint (List jobs for a workflow run attempt)

        Lists jobs for a specific workflow run attempt. You can use parameters to narrow the list of results. For more information
        about using parameters, see Parameters (https://docs.github.com/rest/guides/getting-started-with-the-rest-api#parameters).

        Anyone with read access to the repository can use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

        Endpoint: GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/jobs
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

    .PARAMETER AttemptNumber
        The attempt number of the workflow run.

        Path parameter [ attempt_number ]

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
        Get-GitHubActionsJobsForWorkflowRunAttempt -Owner 'octocat' -Repo 'Hello-World' -RunId 1 -AttemptNumber 1

        Invokes GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/jobs

    .EXAMPLE
        Get-GitHubActionsJobsForWorkflowRunAttempt -Owner 'octocat' -Repo 'Hello-World' -RunId 1 -AttemptNumber 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/list-jobs-for-workflow-run-attempt
        Category: actions / workflow-jobs

    .LINK
        https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#list-jobs-for-a-workflow-run-attempt
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsJobsForWorkflowRunAttempt.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsJobsForWorkflowRunAttempt')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RunId,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$AttemptNumber,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RunId = 'run_id'; AttemptNumber = 'attempt_number' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/jobs'
            OperationId = 'actions/list-jobs-for-workflow-run-attempt'
            PathParameters = $PathValues
            PaginationProperty = 'jobs'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
