function Set-GitHubAgentAutomationEditRepoAutomation {
<#
    .SYNOPSIS
        Update an automation

    .DESCRIPTION
        The Set-GitHubAgentAutomationEditRepoAutomation cmdlet invokes the PATCH method of the /agents/repos/{owner}/{repo}/automations/{automation_id} endpoint (Update an automation)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Updates an existing automation in a repository. The automation
        must be a personal automation belonging to you or a shared automation.
        Omitted fields are left unchanged. The automation's 'type' is immutable.

        GitHub App installation access tokens can update shared automations.
        The installation must belong to the repository owner and the token must have
        "Agent tasks" repository permissions (write). Personal automations require a user token.

        To call this endpoint, you must have write access to the repository and the
        "Allow automations" setting must be enabled for the repository.

        To call this endpoint, OAuth app tokens and personal access tokens (classic)
        need the 'repo' scope.

        Fine-grained access tokens for "Update an automation"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - GitHub App installation access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (write)

        Endpoint: PATCH /agents/repos/{owner}/{repo}/automations/{automation_id}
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

    .PARAMETER Name
        The name of the automation.

    .PARAMETER Enabled
        Set to true to enable, false to disable. Omit to leave unchanged.

    .PARAMETER RequireActorWritePermission
        When true, event-triggered runs require the event actor to have repo write permission, even when the org's allow_read_access_triggers policy is enabled. When policy validation is enabled, explicitly setting false returns 422 if effective organization or repository policy disallows read-access triggers. The actor requirement does not apply to interval-scheduled runs, which always run as the automation owner. Omit to leave unchanged.

        Body property [ require_actor_write_permission ]

    .PARAMETER ContinuousHistory
        When true, runs of this automation build on the session history of its previous runs, and runs of the same automation are serialized. Not tracked in revision history. Omit to leave unchanged.

        Body property [ continuous_history ]

    .PARAMETER Model
        The model to use for sessions triggered by this automation. Omit to leave unchanged. Send an empty string to clear the override and let the platform select the model.

    .PARAMETER ReasoningEffort
        The reasoning effort to use for sessions triggered by this automation. Omit to leave unchanged. Send an empty string to clear the override and use the model's default.

        Body property [ reasoning_effort ]

        Allowed values:
        'none', 'low', 'medium', 'high', 'xhigh', 'max'

    .PARAMETER Triggers
        Trigger configuration for the automation.

    .PARAMETER Prompt
        The prompt for the automation.

    .PARAMETER Tools
        The tools available to the automation. Send an empty array to clear all tools.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        The automation fields to update. Omitted fields are left unchanged.

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubAgentAutomationEditRepoAutomation -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>'

        Invokes PATCH /agents/repos/{owner}/{repo}/automations/{automation_id}

    .EXAMPLE
        Set-GitHubAgentAutomationEditRepoAutomation -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>' -Body @{ name = 'Issue triage and prioritization' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/edit-repo-automation
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#update-an-automation
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/Set-GitHubAgentAutomationEditRepoAutomation.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetAgentAutomationEditRepoAutomation')]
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

        [string]$Name,

        [switch]$Enabled,

        [switch]$RequireActorWritePermission,

        [switch]$ContinuousHistory,

        [string]$Model,

        [ValidateSet('none', 'low', 'medium', 'high', 'xhigh', 'max')]
        [string]$ReasoningEffort,

        [object]$Triggers,

        [string]$Prompt,

        [string[]]$Tools,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AutomationId = 'automation_id' }
        $BodyMap = @{ Name = 'name'; Enabled = 'enabled'; RequireActorWritePermission = 'require_actor_write_permission'; ContinuousHistory = 'continuous_history'; Model = 'model'; ReasoningEffort = 'reasoning_effort'; Triggers = 'triggers'; Prompt = 'prompt'; Tools = 'tools' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PATCH'
            Path        = '/agents/repos/{owner}/{repo}/automations/{automation_id}'
            OperationId = 'agent-automations/edit-repo-automation'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update an automation')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
