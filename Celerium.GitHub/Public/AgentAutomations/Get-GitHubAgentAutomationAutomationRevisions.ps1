function Get-GitHubAgentAutomationAutomationRevisions {
<#
    .SYNOPSIS
        List revisions for an automation

    .DESCRIPTION
        The Get-GitHubAgentAutomationAutomationRevisions cmdlet invokes the GET method of the /agents/repos/{owner}/{repo}/automations/{automation_id}/revisions endpoint (List revisions for an automation)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Returns a list of revisions for an automation, ordered from newest to oldest.

        Access follows the automation's own ownership rules: a user-owned automation's
        history is readable only by its creator, and a repository-owned automation's
        history follows repository read access. History remains readable after the
        automation is deleted.

        Follow the opaque cursor in the 'rel="next"' link from the 'Link' header to
        continue when more revisions are available.

        Fine-grained access tokens for "List revisions for an automation"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read)

        GitHub App installation access tokens are not supported for this endpoint.

        Endpoint: GET /agents/repos/{owner}/{repo}/automations/{automation_id}/revisions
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

    .PARAMETER Cursor
        Opaque cursor identifying where to continue reading revision history,
        taken from the 'next' link of a previous response. Omit to start from
        the most recent revision.

        Query parameter [ cursor ]

    .PARAMETER PerPage
        The number of results per page (max 100).

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentAutomationAutomationRevisions -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>'

        Invokes GET /agents/repos/{owner}/{repo}/automations/{automation_id}/revisions

    .EXAMPLE
        Get-GitHubAgentAutomationAutomationRevisions -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/list-automation-revisions
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-revisions-for-an-automation
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Get-GitHubAgentAutomationAutomationRevisions.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentAutomationAutomationRevisions')]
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

        [string]$Cursor,

        [long]$PerPage,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AutomationId = 'automation_id' }
        $QueryMap = @{ Cursor = 'cursor'; PerPage = 'per_page' }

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
            Path        = '/agents/repos/{owner}/{repo}/automations/{automation_id}/revisions'
            OperationId = 'agent-automations/list-automation-revisions'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
