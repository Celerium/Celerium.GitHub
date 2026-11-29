function Get-GitHubActionsJobForWorkflowRun {
<#
    .SYNOPSIS
        Get a job for a workflow run

    .DESCRIPTION
        The Get-GitHubActionsJobForWorkflowRun cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/jobs/{job_id} endpoint (Get a job for a workflow run)

        Gets a specific job in a workflow run.

        Anyone with read access to the repository can use this endpoint.

        If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/actions/jobs/{job_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER JobId
        The unique identifier of the job.

        Path parameter [ job_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsJobForWorkflowRun -Owner 'octocat' -Repo 'Hello-World' -JobId 1

        Invokes GET /repos/{owner}/{repo}/actions/jobs/{job_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-job-for-workflow-run
        Category: actions / workflow-jobs

    .LINK
        https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#get-a-job-for-a-workflow-run
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsJobForWorkflowRun.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsJobForWorkflowRun')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$JobId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; JobId = 'job_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/jobs/{job_id}'
            OperationId = 'actions/get-job-for-workflow-run'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
