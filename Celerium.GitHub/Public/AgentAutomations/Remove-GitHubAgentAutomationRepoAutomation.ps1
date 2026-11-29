function Remove-GitHubAgentAutomationRepoAutomation {
<#
    .SYNOPSIS
        Delete an automation

    .DESCRIPTION
        The Remove-GitHubAgentAutomationRepoAutomation cmdlet invokes the DELETE method of the /agents/repos/{owner}/{repo}/automations/{automation_id} endpoint (Delete an automation)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Deletes an automation in a repository. The automation must be a personal
        automation belonging to you or a shared automation.
        Data dedicated to the automation is also deleted when present and may remain
        recoverable for a limited period according to the configured retention policy.

        GitHub App installation access tokens can delete shared automations.
        The installation must belong to the repository owner and the token must have
        "Agent tasks" repository permissions (write). Personal automations require a user token.

        To call this endpoint, you must have write access to the repository and the
        "Allow automations" setting must be enabled for the repository.

        To call this endpoint, OAuth app tokens and personal access tokens (classic)
        need the 'repo' scope.

        Fine-grained access tokens for "Delete an automation"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - GitHub App installation access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (write)

        Endpoint: DELETE /agents/repos/{owner}/{repo}/automations/{automation_id}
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
        Remove-GitHubAgentAutomationRepoAutomation -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>'

        Invokes DELETE /agents/repos/{owner}/{repo}/automations/{automation_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/delete-repo-automation
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#delete-an-automation
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Remove-GitHubAgentAutomationRepoAutomation.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveAgentAutomationRepoAutomation')]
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
            Method      = 'DELETE'
            Path        = '/agents/repos/{owner}/{repo}/automations/{automation_id}'
            OperationId = 'agent-automations/delete-repo-automation'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an automation')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
