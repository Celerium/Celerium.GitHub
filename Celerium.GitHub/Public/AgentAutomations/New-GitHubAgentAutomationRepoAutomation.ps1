function New-GitHubAgentAutomationRepoAutomation {
<#
    .SYNOPSIS
        Create an automation for a repository

    .DESCRIPTION
        The New-GitHubAgentAutomationRepoAutomation cmdlet invokes the POST method of the /agents/repos/{owner}/{repo}/automations endpoint (Create an automation for a repository)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Creates a new automation in a repository. Personal automations are private to
        their creator. Shared automations are visible to anyone with read access to
        the repository and manageable by anyone with write access to the repository.

        GitHub App installation access tokens can create shared automations by setting
        'type' to 'shared'. The installation must belong to the repository owner and
        the token must have "Agent tasks"
        repository permissions (write). Personal automations require a user token.
        For installation tokens, 'created_by' identifies the App's bot account.

        To call this endpoint, you must have write access to the repository and the
        "Allow automations" setting must be enabled for the repository.

        To call this endpoint, OAuth app tokens and personal access tokens (classic)
        need the 'repo' scope.

        Fine-grained access tokens for "Create an automation for a repository"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - GitHub App installation access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (write)

        Endpoint: POST /agents/repos/{owner}/{repo}/automations
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Name
        The name of the automation.

        Required unless -Body is used

    .PARAMETER Prompt
        The prompt for the automation.

        Required unless -Body is used

    .PARAMETER Triggers
        Trigger configuration for the automation.

    .PARAMETER Model
        The model to use for sessions triggered by this automation. Omit or leave empty to let the platform select the model.

    .PARAMETER ReasoningEffort
        The reasoning effort to use for sessions triggered by this automation. Omit or leave empty to use the model's default.

        Body property [ reasoning_effort ]

        Allowed values:
        'none', 'low', 'medium', 'high', 'xhigh', 'max'

    .PARAMETER Tools
        The tools available to the automation.

    .PARAMETER Enabled
        Whether the automation should be created enabled. Defaults to true when omitted.

    .PARAMETER Type
        The type of automation, fixed at creation. 'personal' keeps it private to its creator and its runs act as that user. 'shared' makes it belong to the repository, visible to anyone with read access to the repository and maintainable by anyone with write access to the repository, and its runs act as the Copilot app rather than as a person. 'shared' is rejected when repository ownership is not available for the repository. Supported values: 'personal', 'shared'. Defaults to 'personal'.

        Default value: personal

        Allowed values:
        'personal', 'shared'

    .PARAMETER RequireActorWritePermission
        When true, event-triggered runs require the event actor to have repo write permission, even when the org's allow_read_access_triggers policy is enabled. When policy validation is enabled, explicitly setting false returns 422 if effective organization or repository policy disallows read-access triggers. If omitted, defaults to false when policy permits read-access triggers, otherwise true. The actor requirement does not apply to interval-scheduled runs, which always run as the automation owner.

        Body property [ require_actor_write_permission ]

    .PARAMETER ContinuousHistory
        When true, runs of this automation build on the session history of its previous runs, and runs of the same automation are serialized. Not tracked in revision history. Defaults to false.

        Body property [ continuous_history ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        The automation configuration to create.

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubAgentAutomationRepoAutomation -Owner 'octocat' -Repo 'Hello-World' -Name 'Issue triage' -Prompt '<prompt>' -Body @{ key = 'value' }

        Invokes POST /agents/repos/{owner}/{repo}/automations

    .EXAMPLE
        New-GitHubAgentAutomationRepoAutomation -Owner 'octocat' -Repo 'Hello-World' -Body @{ name = 'Issue triage' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/create-repo-automation
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#create-an-automation-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/New-GitHubAgentAutomationRepoAutomation.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewAgentAutomationRepoAutomation')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Prompt,

        [object]$Triggers,

        [string]$Model,

        [ValidateSet('none', 'low', 'medium', 'high', 'xhigh', 'max')]
        [string]$ReasoningEffort,

        [string[]]$Tools,

        [switch]$Enabled,

        [ValidateSet('personal', 'shared')]
        [string]$Type,

        [switch]$RequireActorWritePermission,

        [switch]$ContinuousHistory,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Name = 'name'; Prompt = 'prompt'; Triggers = 'triggers'; Model = 'model'; ReasoningEffort = 'reasoning_effort'; Tools = 'tools'; Enabled = 'enabled'; Type = 'type'; RequireActorWritePermission = 'require_actor_write_permission'; ContinuousHistory = 'continuous_history' }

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
            Method      = 'POST'
            Path        = '/agents/repos/{owner}/{repo}/automations'
            OperationId = 'agent-automations/create-repo-automation'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create an automation for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
