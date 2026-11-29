function Get-GitHubAgentTaskTasks {
<#
    .SYNOPSIS
        List tasks

    .DESCRIPTION
        The Get-GitHubAgentTaskTasks cmdlet invokes the GET method of the /agents/tasks endpoint (List tasks)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Returns a list of tasks for the authenticated user

        Fine-grained access tokens for "List tasks"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read)

        GitHub App installation access tokens are not supported for this endpoint.

        Endpoint: GET /agents/tasks
        API version: 2026-03-10

    .PARAMETER PerPage
        The number of results per page (max 100).

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch.

        Query parameter [ page ]

        Default value: 1

    .PARAMETER Sort
        The field to sort results by. Can be 'updated_at' or 'created_at'.

        Query parameter [ sort ]

        Default value: updated_at

        Allowed values:
        'updated_at', 'created_at'

    .PARAMETER Direction
        The direction to sort results. Can be 'asc' or 'desc'.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER State
        Comma-separated list of task states to filter by. Can be any combination of: 'queued', 'in_progress', 'completed', 'failed', 'idle', 'waiting_for_user', 'timed_out', 'cancelled'.

        Query parameter [ state ]

    .PARAMETER IsArchived
        Filter by archived status. When 'true', returns only archived tasks. When 'false' or omitted, returns only non-archived tasks. Defaults to 'false'.

        Query parameter [ is_archived ]

    .PARAMETER Since
        Only show tasks updated at or after this time (ISO 8601 timestamp)

        Query parameter [ since ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentTaskTasks

        Invokes GET /agents/tasks

    .EXAMPLE
        Get-GitHubAgentTaskTasks -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-tasks/list-tasks
        Category: agent-tasks / agent-tasks

    .LINK
        https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#list-tasks
        https://celerium.github.io/Celerium.GitHub/site/AgentTasks/Get-GitHubAgentTaskTasks.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentTaskTasks')]
    param (
        [long]$PerPage,

        [long]$Page,

        [ValidateSet('updated_at', 'created_at')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [string]$State,

        [switch]$IsArchived,

        [datetime]$Since,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ PerPage = 'per_page'; Page = 'page'; Sort = 'sort'; Direction = 'direction'; State = 'state'; IsArchived = 'is_archived'; Since = 'since' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/agents/tasks'
            OperationId = 'agent-tasks/list-tasks'
            PaginationProperty = 'tasks'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
