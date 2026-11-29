function New-GitHubHostedComputeNetworkConfigurationForOrg {
<#
    .SYNOPSIS
        Create a hosted compute network configuration for an organization

    .DESCRIPTION
        The New-GitHubHostedComputeNetworkConfigurationForOrg cmdlet invokes the POST method of the /orgs/{org}/settings/network-configurations endpoint (Create a hosted compute network configuration for an organization)

        Creates a hosted compute network configuration for an organization.

        OAuth app tokens and personal access tokens (classic) need the 'write:network_configurations' scope to use this endpoint.

        Endpoint: POST /orgs/{org}/settings/network-configurations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        Name of the network configuration. Must be between 1 and 100 characters and may only contain upper and lowercase letters a-z, numbers 0-9, '.', '-', and '_'.

        Required unless -Body is used

    .PARAMETER NetworkSettingsIds
        A list of identifiers of the network settings resources to use for the network configuration. Exactly one resource identifier must be specified in the list.

        Required unless -Body is used

        Body property [ network_settings_ids ]

    .PARAMETER ComputeService
        The hosted compute service to use for the network configuration.

        Body property [ compute_service ]

        Allowed values:
        'none', 'actions'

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
        New-GitHubHostedComputeNetworkConfigurationForOrg -Org 'github' -Name 'my-network-configuration' -NetworkSettingsIds 'value1', 'value2' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/settings/network-configurations

    .EXAMPLE
        New-GitHubHostedComputeNetworkConfigurationForOrg -Org 'github' -Body @{ name = 'my-network-configuration' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: hosted-compute/create-network-configuration-for-org
        Category: orgs / network-configurations

    .LINK
        https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#create-a-hosted-compute-network-configuration-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubHostedComputeNetworkConfigurationForOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewHostedComputeNetworkConfigurationForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string[]]$NetworkSettingsIds,

        [ValidateSet('none', 'actions')]
        [string]$ComputeService,

        [string[]]$FailoverNetworkSettingsIds,

        [switch]$FailoverNetworkEnabled,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Name = 'name'; NetworkSettingsIds = 'network_settings_ids'; ComputeService = 'compute_service'; FailoverNetworkSettingsIds = 'failover_network_settings_ids'; FailoverNetworkEnabled = 'failover_network_enabled' }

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
            Path        = '/orgs/{org}/settings/network-configurations'
            OperationId = 'hosted-compute/create-network-configuration-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a hosted compute network configuration for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
