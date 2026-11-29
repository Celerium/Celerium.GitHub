function Get-GitHubActionsDownloadWorkflowRunAttemptLogs {
<#
    .SYNOPSIS
        Download workflow run attempt logs

    .DESCRIPTION
        The Get-GitHubActionsDownloadWorkflowRunAttemptLogs cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/logs endpoint (Download workflow run attempt logs)

        Gets a redirect URL to download an archive of log files for a specific workflow run attempt. This link expires after
        1 minute. Look for 'Location:' in the response header to find the URL for the download.

        Anyone with read access to the repository can use this endpoint.

        If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/logs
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

    .PARAMETER OutFile
        The path of the file the downloaded content is saved to. A file info object is returned

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsDownloadWorkflowRunAttemptLogs -Owner 'octocat' -Repo 'Hello-World' -RunId 1 -AttemptNumber 1

        Invokes GET /repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/logs

    .EXAMPLE
        Get-GitHubActionsDownloadWorkflowRunAttemptLogs -Owner 'octocat' -Repo 'Hello-World' -RunId 1 -AttemptNumber 1 -OutFile '.\download.bin'

        Saves the downloaded content to a file

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/download-workflow-run-attempt-logs
        Category: actions / workflow-runs

    .LINK
        https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#download-workflow-run-attempt-logs
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsDownloadWorkflowRunAttemptLogs.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsDownloadWorkflowRunAttemptLogs')]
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

        [string]$OutFile,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RunId = 'run_id'; AttemptNumber = 'attempt_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/runs/{run_id}/attempts/{attempt_number}/logs'
            OperationId = 'actions/download-workflow-run-attempt-logs'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept', 'OutFile') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
