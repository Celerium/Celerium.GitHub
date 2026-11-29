function Get-GitHubAgentTaskTaskById {
<#
    .SYNOPSIS
        Get a task by ID

    .DESCRIPTION
        The Get-GitHubAgentTaskTaskById cmdlet invokes the GET method of the /agents/tasks/{task_id} endpoint (Get a task by ID)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Returns a task by ID with its associated sessions

        Fine-grained access tokens for "Get a task by ID"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read)

        GitHub App installation access tokens are not supported for this endpoint.

        Endpoint: GET /agents/tasks/{task_id}
        API version: 2026-03-10

    .PARAMETER TaskId
        The unique identifier of the task.

        Path parameter [ task_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentTaskTaskById -TaskId '<task_id>'

        Invokes GET /agents/tasks/{task_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-tasks/get-task-by-id
        Category: agent-tasks / agent-tasks

    .LINK
        https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#get-a-task-by-id
        https://celerium.github.io/Celerium.GitHub/site/AgentTasks/Get-GitHubAgentTaskTaskById.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentTaskTaskById')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TaskId,

        [string]$Accept
    )

    process {

        $PathMap = @{ TaskId = 'task_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/agents/tasks/{task_id}'
            OperationId = 'agent-tasks/get-task-by-id'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
