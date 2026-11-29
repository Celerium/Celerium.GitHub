function Get-GitHubAgentAutomationRepoAutomations {
<#
    .SYNOPSIS
        List automations for a repository

    .DESCRIPTION
        The Get-GitHubAgentAutomationRepoAutomations cmdlet invokes the GET method of the /agents/repos/{owner}/{repo}/automations endpoint (List automations for a repository)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Returns a paginated list of automations for a repository, including shared
        automations and personal automations created by the caller.
        'total_count' is the number of caller-visible automations matching the supplied
        filters across all pages. Use the 'type' field to distinguish personal and shared
        automations.

        GitHub App installation access tokens can list shared automations.
        The installation must belong to the repository owner and the token must have
        "Agent tasks" repository permissions (read). Personal automations require a user token.

        To call this endpoint, OAuth app tokens and personal access tokens (classic)
        need the 'repo' scope.

        Fine-grained access tokens for "List automations for a repository"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - GitHub App installation access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read)

        Endpoint: GET /agents/repos/{owner}/{repo}/automations
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Page
        The page number of the results to fetch.

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 100).

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Type
        Filter automations by type. 'personal' returns automations owned by their creator, 'shared' returns automations owned by the repository. Omit to return both.

        Query parameter [ type ]

        Allowed values:
        'personal', 'shared'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentAutomationRepoAutomations -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /agents/repos/{owner}/{repo}/automations

    .EXAMPLE
        Get-GitHubAgentAutomationRepoAutomations -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/list-repo-automations
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-automations-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Get-GitHubAgentAutomationRepoAutomations.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentAutomationRepoAutomations')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [long]$Page,

        [long]$PerPage,

        [ValidateSet('personal', 'shared')]
        [string]$Type,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Page = 'page'; PerPage = 'per_page'; Type = 'type' }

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
            Path        = '/agents/repos/{owner}/{repo}/automations'
            OperationId = 'agent-automations/list-repo-automations'
            PathParameters = $PathValues
            PaginationProperty = 'automations'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
