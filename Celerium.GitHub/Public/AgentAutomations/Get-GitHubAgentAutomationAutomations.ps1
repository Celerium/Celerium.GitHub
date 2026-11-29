function Get-GitHubAgentAutomationAutomations {
<#
    .SYNOPSIS
        List automations for user

    .DESCRIPTION
        The Get-GitHubAgentAutomationAutomations cmdlet invokes the GET method of the /agents/automations endpoint (List automations for user)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Lists automations created by the authenticated user across repositories they can read.
        This includes both personal and shared automations created by the caller, but excludes
        shared automations created by another user.

        Use the repository-scoped list operation for those automations. The 'type' filter
        only narrows this creator-scoped collection.

        To call this endpoint, OAuth app tokens and personal access tokens (classic)
        need the 'repo' scope.

        Fine-grained access tokens for "List automations for user"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read)

        GitHub App installation access tokens are not supported for this endpoint.

        Endpoint: GET /agents/automations
        API version: 2026-03-10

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
        Get-GitHubAgentAutomationAutomations

        Invokes GET /agents/automations

    .EXAMPLE
        Get-GitHubAgentAutomationAutomations -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/list-automations
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-automations-for-user
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Get-GitHubAgentAutomationAutomations.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentAutomationAutomations')]
    param (
        [long]$Page,

        [long]$PerPage,

        [ValidateSet('personal', 'shared')]
        [string]$Type,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ Page = 'page'; PerPage = 'per_page'; Type = 'type' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/agents/automations'
            OperationId = 'agent-automations/list-automations'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
