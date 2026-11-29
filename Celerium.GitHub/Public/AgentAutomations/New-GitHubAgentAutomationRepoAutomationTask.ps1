function New-GitHubAgentAutomationRepoAutomationTask {
<#
    .SYNOPSIS
        Run an automation

    .DESCRIPTION
        The New-GitHubAgentAutomationRepoAutomationTask cmdlet invokes the POST method of the /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks endpoint (Run an automation)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Runs an automation in a repository. Set 'event' to 'manual' and optionally include
        'context' of up to 10,000 characters, which will be injected into the automation's
        prompt.

        The repository must have the "Allow automations" setting enabled, and the automation
        must be a personal automation belonging to you or a shared automation.

        GitHub App installation access tokens can run shared automations.
        The installation must belong to the repository owner and the token must have
        "Agent tasks" repository permissions (write). Personal automations require a user token.

        A successful response accepts the run request and includes a preallocated
        'task_id'. User tokens can fetch it with the "Get a task by repo" Agent tasks
        API. GitHub App installation tokens can list tasks for the automation in the
        repository and match the returned 'task_id'. The response does not confirm
        execution or task creation. Task creation is asynchronous, so fetching the
        task immediately may return '404 Not Found', and downstream skips or failures
        can prevent its creation.

        To call this endpoint, you must have write access to the repository.

        To call this endpoint, OAuth app tokens and personal access tokens (classic)
        need the 'repo' scope.

        Fine-grained access tokens for "Run an automation"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - GitHub App installation access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (write)

        Endpoint: POST /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks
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

    .PARAMETER BodyEvent
        The event to trigger. Only 'manual' is supported.

        Required unless -Body is used

        Body property [ event ]

        Allowed values:
        'manual'

    .PARAMETER Context
        Additional context for this automation run, up to 10,000 characters. Supported only when 'event' is 'manual'. The context supplements the automation's configured instructions.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        Configuration for the automation run.

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubAgentAutomationRepoAutomationTask -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>' -BodyEvent m -Body @{ key = 'value' }

        Invokes POST /agents/repos/{owner}/{repo}/automations/{automation_id}/tasks

    .EXAMPLE
        New-GitHubAgentAutomationRepoAutomationTask -Owner 'octocat' -Repo 'Hello-World' -AutomationId '<automation_id>' -Body @{ event = m }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-automations/create-repo-automation-task
        Category: agent-automations / agent-automations

    .LINK
        https://docs.github.com/rest/agent-automations/agent-automations?apiVersion=2026-03-10#run-an-automation
        https://celerium.github.io/Celerium.GitHub/site/AgentAutomations/New-GitHubAgentAutomationRepoAutomationTask.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewAgentAutomationRepoAutomationTask')]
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

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('manual')]
        [string]$BodyEvent,

        [string]$Context,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AutomationId = 'automation_id' }
        $BodyMap = @{ BodyEvent = 'event'; Context = 'context' }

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
            Path        = '/agents/repos/{owner}/{repo}/automations/{automation_id}/tasks'
            OperationId = 'agent-automations/create-repo-automation-task'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Run an automation')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
