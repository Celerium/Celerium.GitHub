function Set-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg {
<#
    .SYNOPSIS
        Set repository access for a self-hosted runner group in an organization

    .DESCRIPTION
        The Set-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg cmdlet invokes the PUT method of the /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories endpoint (Set repository access for a self-hosted runner group in an organization)

        Replaces the list of repositories that have access to a self-hosted runner group configured in an organization.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RunnerGroupId
        Unique identifier of the self-hosted runner group.

        Path parameter [ runner_group_id ]

    .PARAMETER SelectedRepositoryIds
        List of repository IDs that can access the runner group.

        Required unless -Body is used

        Body property [ selected_repository_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg -Org 'github' -RunnerGroupId 1 -SelectedRepositoryIds 1, 2 -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories

    .EXAMPLE
        Set-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg -Org 'github' -RunnerGroupId 1 -Body @{ selected_repository_ids = 1, 2 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/set-repo-access-to-self-hosted-runner-group-in-org
        Category: actions / self-hosted-runner-groups

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#set-repository-access-for-a-self-hosted-runner-group-in-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsRepoAccessToSelfHostedRunnerGroupInOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RunnerGroupId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [long[]]$SelectedRepositoryIds,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RunnerGroupId = 'runner_group_id' }
        $BodyMap = @{ SelectedRepositoryIds = 'selected_repository_ids' }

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
            Path        = '/orgs/{org}/actions/runner-groups/{runner_group_id}/repositories'
            OperationId = 'actions/set-repo-access-to-self-hosted-runner-group-in-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set repository access for a self-hosted runner group in an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
