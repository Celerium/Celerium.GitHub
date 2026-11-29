function Get-GitHubActionsWorkflowRunUsage {
<#
    .SYNOPSIS
        Get workflow run usage

    .DESCRIPTION
        The Get-GitHubActionsWorkflowRunUsage cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runs/{run_id}/timing endpoint (Get workflow run usage)

        [!WARNING]
        This endpoint is in the process of closing down. Refer to "Actions Get workflow usage and Get workflow run usage endpoints closing down (https://github.blog/changelog/2025-02-02-actions-get-workflow-usage-and-get-workflow-run-usage-endpoints-closing-down/)" for more information.

        Gets the number of billable minutes and total run time for a specific workflow run. Billable minutes only apply to workflows in private repositories that use GitHub-hosted runners. Usage is listed for each GitHub-hosted runner operating system in milliseconds. Any job re-runs are also included in the usage. The usage does not include the multiplier for macOS and Windows runners and is not rounded up to the nearest whole minute. For more information, see "Managing billing for GitHub Actions (https://docs.github.com/github/setting-up-and-managing-billing-and-payments-on-github/managing-billing-for-github-actions)".

        Anyone with read access to the repository can use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

        Endpoint: GET /repos/{owner}/{repo}/actions/runs/{run_id}/timing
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
        Get-GitHubActionsWorkflowRunUsage -Owner 'octocat' -Repo 'Hello-World' -RunId 1

        Invokes GET /repos/{owner}/{repo}/actions/runs/{run_id}/timing

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-workflow-run-usage
        Category: actions / workflow-runs
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/actions/workflow-runs?apiVersion=2026-03-10#get-workflow-run-usage
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflowRunUsage.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsWorkflowRunUsage')]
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
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/runs/{run_id}/timing'
            OperationId = 'actions/get-workflow-run-usage'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
