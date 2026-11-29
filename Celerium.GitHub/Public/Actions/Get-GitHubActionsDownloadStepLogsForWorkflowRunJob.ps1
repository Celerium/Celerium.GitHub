function Get-GitHubActionsDownloadStepLogsForWorkflowRunJob {
<#
    .SYNOPSIS
        Download step logs for a workflow run job

    .DESCRIPTION
        The Get-GitHubActionsDownloadStepLogsForWorkflowRunJob cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/jobs/{job_id}/steps/{step_number}/logs endpoint (Download step logs for a workflow run job)

        Gets a redirect URL to download a plain text file of logs for a specific step of a workflow job. This link expires after
        1 minute. Look for 'Location:' in the response header to find the URL for the download.

        This endpoint is intended for selective retrieval of one step. To download complete job logs, use the
        job logs endpoint (https://docs.github.com/rest/actions/workflow-jobs#download-job-logs-for-a-workflow-run).

        Anyone with read access to the repository can use this endpoint.

        If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/actions/jobs/{job_id}/steps/{step_number}/logs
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

    .PARAMETER StepNumber
        The number assigned to the step, as shown in the 'number' field of the workflow job's 'steps' array.

        Path parameter [ step_number ]

    .PARAMETER OutFile
        The path of the file the downloaded content is saved to. A file info object is returned

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsDownloadStepLogsForWorkflowRunJob -Owner 'octocat' -Repo 'Hello-World' -JobId 1 -StepNumber 1

        Invokes GET /repos/{owner}/{repo}/actions/jobs/{job_id}/steps/{step_number}/logs

    .EXAMPLE
        Get-GitHubActionsDownloadStepLogsForWorkflowRunJob -Owner 'octocat' -Repo 'Hello-World' -JobId 1 -StepNumber 1 -OutFile '.\download.bin'

        Saves the downloaded content to a file

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/download-step-logs-for-workflow-run-job
        Category: actions / workflow-jobs

    .LINK
        https://docs.github.com/rest/actions/workflow-jobs?apiVersion=2026-03-10#download-step-logs-for-a-workflow-run-job
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsDownloadStepLogsForWorkflowRunJob.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsDownloadStepLogsForWorkflowRunJob')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$JobId,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$StepNumber,

        [string]$OutFile,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; JobId = 'job_id'; StepNumber = 'step_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/jobs/{job_id}/steps/{step_number}/logs'
            OperationId = 'actions/download-step-logs-for-workflow-run-job'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept', 'OutFile') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
