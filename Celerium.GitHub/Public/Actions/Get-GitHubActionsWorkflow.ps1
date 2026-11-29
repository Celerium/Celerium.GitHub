function Get-GitHubActionsWorkflow {
<#
    .SYNOPSIS
        Get a workflow

    .DESCRIPTION
        The Get-GitHubActionsWorkflow cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/workflows/{workflow_id} endpoint (Get a workflow)

        Gets a specific workflow. You can replace 'workflow_id' with the workflow
        file name. For example, you could use 'main.yaml'.

        Anyone with read access to the repository can use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

        Endpoint: GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}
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
        Get-GitHubActionsWorkflow -Owner 'octocat' -Repo 'Hello-World' -WorkflowId @{ key = 'value' }

        Invokes GET /repos/{owner}/{repo}/actions/workflows/{workflow_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-workflow
        Category: actions / workflows

    .LINK
        https://docs.github.com/rest/actions/workflows?apiVersion=2026-03-10#get-a-workflow
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflow.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsWorkflow')]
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
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/workflows/{workflow_id}'
            OperationId = 'actions/get-workflow'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
