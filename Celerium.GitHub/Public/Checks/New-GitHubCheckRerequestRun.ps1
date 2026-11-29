function New-GitHubCheckRerequestRun {
<#
    .SYNOPSIS
        Rerequest a check run

    .DESCRIPTION
        The New-GitHubCheckRerequestRun cmdlet invokes the POST method of the /repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest endpoint (Rerequest a check run)

        Triggers GitHub to rerequest an existing check run, without pushing new code to a repository. This endpoint will trigger the 'check_run' webhook (https://docs.github.com/webhooks/event-payloads/#check_run) event with the action 'rerequested'. When a check run is 'rerequested', the 'status' of the check suite it belongs to is reset to 'queued' and the 'conclusion' is cleared. The check run itself is not updated. GitHub apps recieving the 'check_run' webhook (https://docs.github.com/webhooks/event-payloads/#check_run) with the 'rerequested' action should then decide if the check run should be reset or updated and call the update 'check_run' endpoint (https://docs.github.com/rest/checks/runs#update-a-check-run) to update the check_run if desired.

        For more information about how to re-run GitHub Actions jobs, see "Re-run a job from a workflow run (https://docs.github.com/rest/actions/workflow-runs#re-run-a-job-from-a-workflow-run)".

        Endpoint: POST /repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER CheckRunId
        The unique identifier of the check run.

        Path parameter [ check_run_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCheckRerequestRun -Owner 'octocat' -Repo 'Hello-World' -CheckRunId 1

        Invokes POST /repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: checks/rerequest-run
        Category: checks / runs

    .LINK
        https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#rerequest-a-check-run
        https://celerium.github.io/Celerium.GitHub/site/Checks/New-GitHubCheckRerequestRun.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCheckRerequestRun')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$CheckRunId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CheckRunId = 'check_run_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest'
            OperationId = 'checks/rerequest-run'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Rerequest a check run')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
