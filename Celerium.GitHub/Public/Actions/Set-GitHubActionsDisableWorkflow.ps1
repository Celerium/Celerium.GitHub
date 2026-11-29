function Set-GitHubActionsDisableWorkflow {
<#
    .SYNOPSIS
        Disable a workflow

    .DESCRIPTION
        The Set-GitHubActionsDisableWorkflow cmdlet invokes the PUT method of the /repos/{owner}/{repo}/actions/workflows/{workflow_id}/disable endpoint (Disable a workflow)

        Disables a workflow and sets the 'state' of the workflow to 'disabled_manually'. You can replace 'workflow_id' with the workflow file name. For example, you could use 'main.yaml'.

        OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: PUT /repos/{owner}/{repo}/actions/workflows/{workflow_id}/disable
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsDisableWorkflow -Owner 'octocat' -Repo 'Hello-World' -WorkflowId @{ key = 'value' }

        Invokes PUT /repos/{owner}/{repo}/actions/workflows/{workflow_id}/disable

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/disable-workflow
        Category: actions / workflows

    .LINK
        https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#disable-a-workflow
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsDisableWorkflow.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsDisableWorkflow')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [object]$WorkflowId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; WorkflowId = 'workflow_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/repos/{owner}/{repo}/actions/workflows/{workflow_id}/disable'
            OperationId = 'actions/disable-workflow'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Disable a workflow')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
