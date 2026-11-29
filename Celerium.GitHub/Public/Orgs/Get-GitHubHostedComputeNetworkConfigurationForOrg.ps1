function Get-GitHubHostedComputeNetworkConfigurationForOrg {
<#
    .SYNOPSIS
        Get a hosted compute network configuration for an organization

    .DESCRIPTION
        The Get-GitHubHostedComputeNetworkConfigurationForOrg cmdlet invokes the GET method of the /orgs/{org}/settings/network-configurations/{network_configuration_id} endpoint (Get a hosted compute network configuration for an organization)

        Gets a hosted compute network configuration configured in an organization.

        OAuth app tokens and personal access tokens (classic) need the 'read:network_configurations' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/settings/network-configurations/{network_configuration_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER NetworkConfigurationId
        Unique identifier of the hosted compute network configuration.

        Path parameter [ network_configuration_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubHostedComputeNetworkConfigurationForOrg -Org 'github' -NetworkConfigurationId '<network_configuration_id>'

        Invokes GET /orgs/{org}/settings/network-configurations/{network_configuration_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: hosted-compute/get-network-configuration-for-org
        Category: orgs / network-configurations

    .LINK
        https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#get-a-hosted-compute-network-configuration-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubHostedComputeNetworkConfigurationForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHHostedComputeNetworkConfigurationForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$NetworkConfigurationId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; NetworkConfigurationId = 'network_configuration_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/settings/network-configurations/{network_configuration_id}'
            OperationId = 'hosted-compute/get-network-configuration-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
