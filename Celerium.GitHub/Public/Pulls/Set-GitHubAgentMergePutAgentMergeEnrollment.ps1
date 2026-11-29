function Set-GitHubAgentMergePutAgentMergeEnrollment {
<#
    .SYNOPSIS
        Update Agent Merge configuration for a pull request

    .DESCRIPTION
        The Set-GitHubAgentMergePutAgentMergeEnrollment cmdlet invokes the PUT method of the /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge endpoint (Update Agent Merge configuration for a pull request)

        Updates the Agent Merge configuration for a pull request, enabling Agent Merge
        or changing the allowed actions that Copilot is allowed to take on the pull
        request.

        If Agent Merge is currently enabled for the pull request, only the user
        who most recently enabled it may change its allowed actions.

        If enrollment eligibility cannot be determined, the operation returns '503'.

        This endpoint is only available to users with a Copilot subscription,
        excluding Copilot Free users. You must have write access to the repository,
        the pull request must not be from a fork or part of a stack, and the repository
        must have the "Allow automations" setting enabled.

        OAuth app tokens and personal access tokens (classic) need the repo scope for private or internal repositories, or the public_repo scope for public repositories.

        Endpoint: PUT /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER PullNumber
        The number that identifies the pull request.

        Path parameter [ pull_number ]

    .PARAMETER AllowedActions
        The set of actions that Copilot may perform on the pull request.

        Required unless -Body is used

        Body property [ allowed_actions ]

        Allowed values:
        'fix_ci', 'resolve_merge_conflicts'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        The Agent Merge enrollment configuration

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubAgentMergePutAgentMergeEnrollment -Owner 'octocat' -Repo 'Hello-World' -PullNumber 42 -AllowedActions 'fix_ci' -Body @{ key = 'value' }

        Invokes PUT /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge

    .EXAMPLE
        Set-GitHubAgentMergePutAgentMergeEnrollment -Owner 'octocat' -Repo 'Hello-World' -PullNumber 42 -Body @{ allowed_actions = 'fix_ci' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-merge/put-agent-merge-enrollment
        Category: pulls / agent-merge

    .LINK
        https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#update-agent-merge-configuration-for-a-pull-request
        https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubAgentMergePutAgentMergeEnrollment.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetAgentMergePutAgentMergeEnrollment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$PullNumber,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('fix_ci', 'resolve_merge_conflicts')]
        [string[]]$AllowedActions,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PullNumber = 'pull_number' }
        $BodyMap = @{ AllowedActions = 'allowed_actions' }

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
            Method      = 'PUT'
            Path        = '/agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge'
            OperationId = 'agent-merge/put-agent-merge-enrollment'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Update Agent Merge configuration for a pull request')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
