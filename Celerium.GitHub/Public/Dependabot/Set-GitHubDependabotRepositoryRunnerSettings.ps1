function Set-GitHubDependabotRepositoryRunnerSettings {
<#
    .SYNOPSIS
        Set repository Dependabot runner settings

    .DESCRIPTION
        The Set-GitHubDependabotRepositoryRunnerSettings cmdlet invokes the PUT method of the /repos/{owner}/{repo}/dependabot/runner-settings endpoint (Set repository Dependabot runner settings)

        Sets the runner Dependabot uses for this repository. This is the same setting
        as on the repository's code security settings page.

        'labeled' turns on labeled runners with exactly one runner label and an optional
        runner group. 'standard' turns them off and clears the label and group.

        Labeled runners are only available for private and internal repositories with
        GitHub Actions enabled. The response returns the settings after the change.

        Repository administrators and users who can manage security products for the
        repository can use this endpoint, subject to enterprise policy. OAuth app tokens
        and personal access tokens (classic) require the 'repo' scope. GitHub App tokens
        and fine-grained personal access tokens require repository Administration write
        permission. Workflow 'GITHUB_TOKEN' access is not supported.

        Endpoint: PUT /repos/{owner}/{repo}/dependabot/runner-settings
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER RunnerType
        'labeled' for labeled runners, 'standard' for standard GitHub-hosted runners.

        Required unless -Body is used

        Body property [ runner_type ]

        Allowed values:
        'standard', 'labeled'

    .PARAMETER RunnerLabels
        Required for 'labeled'. Exactly one non-blank runner label. Not allowed for 'standard'.

        Body property [ runner_labels ]

    .PARAMETER RunnerGroup
        Optional for 'labeled'. Omitted, 'null' or blank means no group. Not allowed for 'standard'.

        Body property [ runner_group ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubDependabotRepositoryRunnerSettings -Owner 'octocat' -Repo 'Hello-World' -RunnerType 'standard' -Body @{ key = 'value' }

        Invokes PUT /repos/{owner}/{repo}/dependabot/runner-settings

    .EXAMPLE
        Set-GitHubDependabotRepositoryRunnerSettings -Owner 'octocat' -Repo 'Hello-World' -Body @{ runner_type = 'standard' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/set-repository-runner-settings
        Category: dependabot / runner-settings

    .LINK
        https://docs.github.com/rest/dependabot/runner-settings?apiVersion=2026-03-10#set-repository-dependabot-runner-settings
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryRunnerSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetDependabotRepositoryRunnerSettings')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('standard', 'labeled')]
        [string]$RunnerType,

        [string[]]$RunnerLabels,

        [string]$RunnerGroup,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ RunnerType = 'runner_type'; RunnerLabels = 'runner_labels'; RunnerGroup = 'runner_group' }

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
            Path        = '/repos/{owner}/{repo}/dependabot/runner-settings'
            OperationId = 'dependabot/set-repository-runner-settings'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set repository Dependabot runner settings')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
