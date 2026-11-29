function Get-GitHubAgentAutomationAutomationRevision {
<#
    .SYNOPSIS
        Get an automation revision

    .DESCRIPTION
        The Get-GitHubAgentAutomationAutomationRevision cmdlet invokes the GET method of the /agents/repos/{owner}/{repo}/automations/{automation_id}/revisions/{revision_id} endpoint (Get an automation revision)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Returns a specific revision of an automation, including its configuration after that change.

        Access follows the automation's own ownership rules: a user-owned automation's
        history is readable only by its creator, and a repository-owned automation's
        history follows repository read access. History remains readable after the
        automation is deleted.

        A revision ID belonging to a different automation returns '404'.

        Fine-grained access tokens for "Get an automation revision"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read)

        GitHub App installation access tokens are not supported for this endpoint.

        Endpoint: GET /agents/repos/{owner}/{repo}/automations/{automation_id}/revisions/{revision_id}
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

    .PARAMETER RevisionId
        The unique identifier of the automation revision.

        Path parameter [ revision_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentAutomationAutomationRevision -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>' -RevisionId '<revision_id>'

        Invokes GET /agents/repos/{owner}/{repo}/automations/{automation_id}/revisions/{revision_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/get-automation-revision
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#get-an-automation-revision
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Get-GitHubAgentAutomationAutomationRevision.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentAutomationAutomationRevision')]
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

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$RevisionId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AutomationId = 'automation_id'; RevisionId = 'revision_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/agents/repos/{owner}/{repo}/automations/{automation_id}/revisions/{revision_id}'
            OperationId = 'agent-automations/get-automation-revision'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
