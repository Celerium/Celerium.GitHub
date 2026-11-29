function New-GitHubAgentTaskTaskInRepo {
<#
    .SYNOPSIS
        Start a task

    .DESCRIPTION
        The New-GitHubAgentTaskTaskInRepo cmdlet invokes the POST method of the /agents/repos/{owner}/{repo}/tasks endpoint (Start a task)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Starts a new Copilot cloud agent task for a repository.

        This endpoint is only available to users with a Copilot Business or Copilot Enterprise subscription.

        Fine-grained access tokens for "Start a task"

        This endpoint works with the following fine-grained token types:

        - GitHub App user access tokens (https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-a-user-access-token-for-a-github-app)
        - Fine-grained personal access tokens (https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)

        The fine-grained token must have the following permission set:

        - "Agent tasks" repository permissions (read and write)

        GitHub App installation access tokens are not supported for this endpoint.

        Endpoint: POST /agents/repos/{owner}/{repo}/tasks
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Prompt
        The user's prompt for the agent

        Required unless -Body is used

    .PARAMETER Model
        The model to use for this task. The allowed models may change over time and depend on the user's GitHub Copilot plan and organization policies. Currently supported values: 'claude-sonnet-4.6', 'claude-opus-4.6', 'gpt-5.2-codex', 'gpt-5.3-codex', 'gpt-5.4', 'claude-sonnet-4.5', 'claude-opus-4.5'

    .PARAMETER CustomAgent
        Optional identifier for a custom agent to use for this task. Use the custom agent's filename without the extension - for example, for a '.github/agents/performance-optimizer.agent.md' custom agent, use 'performance-optimizer'.

        Body property [ custom_agent ]

    .PARAMETER CreatePullRequest
        Whether to create a PR.

        Body property [ create_pull_request ]

    .PARAMETER BaseRef
        Base ref for new branch/PR

        Body property [ base_ref ]

    .PARAMETER HeadRef
        Head ref for existing branch/PR. If provided with 'base_ref', the agent looks up open PR context for 'head_ref' targeting 'base_ref' and commits to 'head_ref' instead of creating a new branch.

        Body property [ head_ref ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        The task creation parameters, including the user's prompt and optional agent settings.

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubAgentTaskTaskInRepo -Owner 'octocat' -Repo 'Hello-World' -Prompt 'Fix the login button on the homepage' -Body @{ key = 'value' }

        Invokes POST /agents/repos/{owner}/{repo}/tasks

    .EXAMPLE
        New-GitHubAgentTaskTaskInRepo -Owner 'octocat' -Repo 'Hello-World' -Body @{ prompt = 'Fix the login button on the homepage' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-tasks/create-task-in-repo
        Category: agent-tasks / agent-tasks

    .LINK
        https://docs.github.com/rest/agent-tasks/agent-tasks?apiVersion=2026-03-10#start-a-task
        https://celerium.github.io/Celerium.GitHub/site/AgentTasks/New-GitHubAgentTaskTaskInRepo.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewAgentTaskTaskInRepo')]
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
        [string]$Prompt,

        [string]$Model,

        [string]$CustomAgent,

        [switch]$CreatePullRequest,

        [string]$BaseRef,

        [string]$HeadRef,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Prompt = 'prompt'; Model = 'model'; CustomAgent = 'custom_agent'; CreatePullRequest = 'create_pull_request'; BaseRef = 'base_ref'; HeadRef = 'head_ref' }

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
            Path        = '/agents/repos/{owner}/{repo}/tasks'
            OperationId = 'agent-tasks/create-task-in-repo'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Start a task')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
