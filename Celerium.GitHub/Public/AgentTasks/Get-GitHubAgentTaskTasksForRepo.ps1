function Get-GitHubAgentTaskTasksForRepo {
<#
    .SYNOPSIS
        List tasks for repository

    .DESCRIPTION
        The Get-GitHubAgentTaskTasksForRepo cmdlet invokes the GET method of the /agents/repos/{owner}/{repo}/tasks endpoint (List tasks for repository)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Returns a list of tasks for a specific repository

        Fine-grained access tokens for "List tasks for repository"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read)

        GitHub App installation access tokens are not supported for this endpoint.

        Endpoint: GET /agents/repos/{owner}/{repo}/tasks
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository. The name is not case sensitive.

        Path parameter [ repo ]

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

    .PARAMETER CreatorId
        Filter tasks by creator user ID. Accepts one or more user IDs.

        Query parameter [ creator_id ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentTaskTasksForRepo -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /agents/repos/{owner}/{repo}/tasks

    .EXAMPLE
        Get-GitHubAgentTaskTasksForRepo -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-tasks/list-tasks-for-repo
        Category: agent-tasks / agent-tasks

    .LINK
        https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#list-tasks-for-repository
        https://celerium.github.io/Celerium.GitHub/site/AgentTasks/Get-GitHubAgentTaskTasksForRepo.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentTaskTasksForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [long]$PerPage,

        [long]$Page,

        [ValidateSet('updated_at', 'created_at')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [string]$State,

        [switch]$IsArchived,

        [datetime]$Since,

        [long[]]$CreatorId,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page'; Sort = 'sort'; Direction = 'direction'; State = 'state'; IsArchived = 'is_archived'; Since = 'since'; CreatorId = 'creator_id' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/agents/repos/{owner}/{repo}/tasks'
            OperationId = 'agent-tasks/list-tasks-for-repo'
            PathParameters = $PathValues
            PaginationProperty = 'tasks'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
