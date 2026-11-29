function Remove-GitHubActionsWorkflowRunLogs {
<#
    .SYNOPSIS
        Delete workflow run logs

    .DESCRIPTION
        The Remove-GitHubActionsWorkflowRunLogs cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/actions/runs/{run_id}/logs endpoint (Delete workflow run logs)

        Deletes all logs for a workflow run.

        OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: DELETE /repos/{owner}/{repo}/actions/runs/{run_id}/logs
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubActionsWorkflowRunLogs -Owner 'octocat' -Repo 'Hello-World' -RunId 1

        Invokes DELETE /repos/{owner}/{repo}/actions/runs/{run_id}/logs

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/delete-workflow-run-logs
        Category: actions / workflow-runs

    .LINK
        https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#delete-workflow-run-logs
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsWorkflowRunLogs.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsWorkflowRunLogs')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RunId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RunId = 'run_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/actions/runs/{run_id}/logs'
            OperationId = 'actions/delete-workflow-run-logs'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete workflow run logs')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
