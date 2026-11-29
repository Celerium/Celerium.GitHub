function Set-GitHubActionsSelfHostedRunnerGroupForOrg {
<#
    .SYNOPSIS
        Update a self-hosted runner group for an organization

    .DESCRIPTION
        The Set-GitHubActionsSelfHostedRunnerGroupForOrg cmdlet invokes the PATCH method of the /orgs/{org}/actions/runner-groups/{runner_group_id} endpoint (Update a self-hosted runner group for an organization)

        Updates the 'name' and 'visibility' of a self-hosted runner group in an organization.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PATCH /orgs/{org}/actions/runner-groups/{runner_group_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RunnerGroupId
        Unique identifier of the self-hosted runner group.

        Path parameter [ runner_group_id ]

    .PARAMETER Name
        Name of the runner group.

        Required unless -Body is used

    .PARAMETER Visibility
        Visibility of a runner group. You can select all repositories, select individual repositories, or all private repositories.

        Allowed values:
        'selected', 'all', 'private'

    .PARAMETER AllowsPublicRepositories
        Whether the runner group can be used by 'public' repositories.

        Body property [ allows_public_repositories ]

    .PARAMETER RestrictedToWorkflows
        If 'true', the runner group will be restricted to running only the workflows specified in the 'selected_workflows' array.

        Body property [ restricted_to_workflows ]

    .PARAMETER SelectedWorkflows
        List of workflows the runner group should be allowed to run. This setting will be ignored unless 'restricted_to_workflows' is set to 'true'.

        Body property [ selected_workflows ]

    .PARAMETER NetworkConfigurationId
        The identifier of a hosted compute network configuration.

        Body property [ network_configuration_id ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsSelfHostedRunnerGroupForOrg -Org 'github' -RunnerGroupId 1 -Name 'Expensive hardware runners' -Body @{ key = 'value' }

        Invokes PATCH /orgs/{org}/actions/runner-groups/{runner_group_id}

    .EXAMPLE
        Set-GitHubActionsSelfHostedRunnerGroupForOrg -Org 'github' -RunnerGroupId 1 -Body @{ name = 'Expensive hardware runners' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/update-self-hosted-runner-group-for-org
        Category: actions / self-hosted-runner-groups

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#update-a-self-hosted-runner-group-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsSelfHostedRunnerGroupForOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsSelfHostedRunnerGroupForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RunnerGroupId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [ValidateSet('selected', 'all', 'private')]
        [string]$Visibility,

        [switch]$AllowsPublicRepositories,

        [switch]$RestrictedToWorkflows,

        [string[]]$SelectedWorkflows,

        [string]$NetworkConfigurationId,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RunnerGroupId = 'runner_group_id' }
        $BodyMap = @{ Name = 'name'; Visibility = 'visibility'; AllowsPublicRepositories = 'allows_public_repositories'; RestrictedToWorkflows = 'restricted_to_workflows'; SelectedWorkflows = 'selected_workflows'; NetworkConfigurationId = 'network_configuration_id' }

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
            Path        = '/orgs/{org}/actions/runner-groups/{runner_group_id}'
            OperationId = 'actions/update-self-hosted-runner-group-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a self-hosted runner group for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
