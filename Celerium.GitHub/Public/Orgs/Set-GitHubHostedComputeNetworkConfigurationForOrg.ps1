function Set-GitHubHostedComputeNetworkConfigurationForOrg {
<#
    .SYNOPSIS
        Update a hosted compute network configuration for an organization

    .DESCRIPTION
        The Set-GitHubHostedComputeNetworkConfigurationForOrg cmdlet invokes the PATCH method of the /orgs/{org}/settings/network-configurations/{network_configuration_id} endpoint (Update a hosted compute network configuration for an organization)

        Updates a hosted compute network configuration for an organization.

        OAuth app tokens and personal access tokens (classic) need the 'write:network_configurations' scope to use this endpoint.

        Endpoint: PATCH /orgs/{org}/settings/network-configurations/{network_configuration_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER NetworkConfigurationId
        Unique identifier of the hosted compute network configuration.

        Path parameter [ network_configuration_id ]

    .PARAMETER Name
        Name of the network configuration. Must be between 1 and 100 characters and may only contain upper and lowercase letters a-z, numbers 0-9, '.', '-', and '_'.

    .PARAMETER ComputeService
        The hosted compute service to use for the network configuration.

        Body property [ compute_service ]

        Allowed values:
        'none', 'actions'

    .PARAMETER NetworkSettingsIds
        A list of identifiers of the network settings resources to use for the network configuration. Exactly one resource identifier must be specified in the list.

        Body property [ network_settings_ids ]

    .PARAMETER FailoverNetworkSettingsIds
        A list of identifiers of the failover network settings resources to use for the network configuration. Exactly one resource identifier must be specified in the list.

        Body property [ failover_network_settings_ids ]

    .PARAMETER FailoverNetworkEnabled
        Indicates whether the failover network resource is enabled.

        Body property [ failover_network_enabled ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubHostedComputeNetworkConfigurationForOrg -Org 'github' -NetworkConfigurationId '<network_configuration_id>'

        Invokes PATCH /orgs/{org}/settings/network-configurations/{network_configuration_id}

    .EXAMPLE
        Set-GitHubHostedComputeNetworkConfigurationForOrg -Org 'github' -NetworkConfigurationId '<network_configuration_id>' -Body @{ name = 'my-network-configuration' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: hosted-compute/update-network-configuration-for-org
        Category: orgs / network-configurations

    .LINK
        https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#update-a-hosted-compute-network-configuration-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubHostedComputeNetworkConfigurationForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetHostedComputeNetworkConfigurationForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$NetworkConfigurationId,

        [string]$Name,

        [ValidateSet('none', 'actions')]
        [string]$ComputeService,

        [string[]]$NetworkSettingsIds,

        [string[]]$FailoverNetworkSettingsIds,

        [switch]$FailoverNetworkEnabled,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; NetworkConfigurationId = 'network_configuration_id' }
        $BodyMap = @{ Name = 'name'; ComputeService = 'compute_service'; NetworkSettingsIds = 'network_settings_ids'; FailoverNetworkSettingsIds = 'failover_network_settings_ids'; FailoverNetworkEnabled = 'failover_network_enabled' }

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
            Path        = '/orgs/{org}/settings/network-configurations/{network_configuration_id}'
            OperationId = 'hosted-compute/update-network-configuration-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a hosted compute network configuration for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
