function Get-GitHubAgentAutomationAvailableRepoAutomationTriggers {
<#
    .SYNOPSIS
        List available automation triggers for a repository

    .DESCRIPTION
        The Get-GitHubAgentAutomationAvailableRepoAutomationTriggers cmdlet invokes the GET method of the /agents/repos/{owner}/{repo}/automations/available-triggers endpoint (List available automation triggers for a repository)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Lists available triggers for automations in a repository.

        Each available trigger includes a title and description that can be presented
        in user interfaces, plus a machine-readable schema of filters supported by the
        trigger.

        GitHub App installation access tokens can list available automation triggers.
        The installation must belong to the repository owner and the token must have
        "Agent tasks" repository permissions (read).

        To call this endpoint, OAuth app tokens and personal access tokens (classic)
        need the 'repo' scope.

        Fine-grained access tokens for "List available automation triggers for a repository"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - GitHub App installation access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read)

        Endpoint: GET /agents/repos/{owner}/{repo}/automations/available-triggers
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentAutomationAvailableRepoAutomationTriggers -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /agents/repos/{owner}/{repo}/automations/available-triggers

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/list-available-repo-automation-triggers
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#list-available-automation-triggers-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Get-GitHubAgentAutomationAvailableRepoAutomationTriggers.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentAutomationAvailableRepoAutomationTriggers')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/agents/repos/{owner}/{repo}/automations/available-triggers'
            OperationId = 'agent-automations/list-available-repo-automation-triggers'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
