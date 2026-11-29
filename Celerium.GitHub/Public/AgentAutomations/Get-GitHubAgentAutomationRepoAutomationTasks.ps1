function Get-GitHubAgentAutomationRepoAutomationTasks {
<#
    .SYNOPSIS
        List tasks for an automation in a repository

    .DESCRIPTION
        The Get-GitHubAgentAutomationRepoAutomationTasks cmdlet invokes the GET method of the /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks endpoint (List tasks for an automation in a repository)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Returns a paginated list of tasks created by an automation in the specified
        repository. The automation must belong to that exact repository.

        User-owned automation history is visible only to the automation's creator.
        Repository-owned automation history is visible to callers with read access to
        repository automations. Deleted and unlisted tasks are excluded. Tasks produced
        by private-session agents are excluded unless the caller created the task, is a
        task collaborator, or the task is shared.

        A missing repository, an inaccessible repository, or an automation that does not
        belong to the specified repository returns '404' without revealing which condition
        occurred.

        GitHub App installation access tokens can list tasks for shared automations.
        The installation must belong to the repository owner and the token must have
        "Agent tasks" repository permissions (read). Personal automations require a user token.

        Fine-grained access tokens for "List tasks for an automation in a repository"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - GitHub App installation access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read)

        Endpoint: GET /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER AutomationId
        The unique identifier of the automation.

        Path parameter [ automation_id ]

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

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentAutomationRepoAutomationTasks -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>'

        Invokes GET /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks

    .EXAMPLE
        Get-GitHubAgentAutomationRepoAutomationTasks -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/list-repo-automation-tasks
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-tasks-for-an-automation-in-a-repository
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Get-GitHubAgentAutomationRepoAutomationTasks.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentAutomationRepoAutomationTasks')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$AutomationId,

        [long]$PerPage,

        [long]$Page,

        [ValidateSet('updated_at', 'created_at')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [string]$State,

        [switch]$IsArchived,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AutomationId = 'automation_id' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page'; Sort = 'sort'; Direction = 'direction'; State = 'state'; IsArchived = 'is_archived' }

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
            Path        = '/agents/repos/{owner}/{repo}/automations/{automation_id}/tasks'
            OperationId = 'agent-automations/list-repo-automation-tasks'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
