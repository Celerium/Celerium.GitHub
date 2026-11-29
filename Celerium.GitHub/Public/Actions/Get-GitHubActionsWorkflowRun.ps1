function Get-GitHubActionsWorkflowRun {
<#
    .SYNOPSIS
        Get a workflow run

    .DESCRIPTION
        The Get-GitHubActionsWorkflowRun cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runs/{run_id} endpoint (Get a workflow run)

        Gets a specific workflow run.

        Anyone with read access to the repository can use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

        Endpoint: GET /repos/{owner}/{repo}/actions/runs/{run_id}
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

    .PARAMETER ExcludePullRequests
        If 'true' pull requests are omitted from the response (empty array).

        Query parameter [ exclude_pull_requests ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsWorkflowRun -Owner 'octocat' -Repo 'Hello-World' -RunId 1

        Invokes GET /repos/{owner}/{repo}/actions/runs/{run_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-workflow-run
        Category: actions / workflow-runs

    .LINK
        https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-a-workflow-run
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflowRun.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsWorkflowRun')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RunId,

        [switch]$ExcludePullRequests,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RunId = 'run_id' }
        $QueryMap = @{ ExcludePullRequests = 'exclude_pull_requests' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/runs/{run_id}'
            OperationId = 'actions/get-workflow-run'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
