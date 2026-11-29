function Get-GitHubAgentAutomationRepoAutomation {
<#
    .SYNOPSIS
        Get an automation

    .DESCRIPTION
        The Get-GitHubAgentAutomationRepoAutomation cmdlet invokes the GET method of the /agents/repos/{owner}/{repo}/automations/{automation_id} endpoint (Get an automation)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Fetches a repository automation by ID. The automation must be a personal
        automation belonging to you or a shared automation.

        Shared automations are visible to anyone with read access to the repository.
        The 'created_by' field identifies the creator and is distinct from the automation's
        'type'.

        GitHub App installation access tokens can access shared automations.
        The installation must belong to the repository owner and the token must have
        "Agent tasks" repository permissions (read). Personal automations require a user token.

        To call this endpoint, OAuth app tokens and personal access tokens (classic)
        need the 'repo' scope.

        Fine-grained access tokens for "Get an automation"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - GitHub App installation access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read)

        Endpoint: GET /agents/repos/{owner}/{repo}/automations/{automation_id}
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentAutomationRepoAutomation -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>'

        Invokes GET /agents/repos/{owner}/{repo}/automations/{automation_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/get-repo-automation
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#get-an-automation
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Get-GitHubAgentAutomationRepoAutomation.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentAutomationRepoAutomation')]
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

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AutomationId = 'automation_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/agents/repos/{owner}/{repo}/automations/{automation_id}'
            OperationId = 'agent-automations/get-repo-automation'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
