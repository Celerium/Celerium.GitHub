function Remove-GitHubHostedComputeNetworkConfigurationFromOrg {
<#
    .SYNOPSIS
        Delete a hosted compute network configuration from an organization

    .DESCRIPTION
        The Remove-GitHubHostedComputeNetworkConfigurationFromOrg cmdlet invokes the DELETE method of the /orgs/{org}/settings/network-configurations/{network_configuration_id} endpoint (Delete a hosted compute network configuration from an organization)

        Deletes a hosted compute network configuration from an organization.

        OAuth app tokens and personal access tokens (classic) need the 'write:network_configurations' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/settings/network-configurations/{network_configuration_id}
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
        Remove-GitHubHostedComputeNetworkConfigurationFromOrg -Org 'github' -NetworkConfigurationId '<network_configuration_id>'

        Invokes DELETE /orgs/{org}/settings/network-configurations/{network_configuration_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: hosted-compute/delete-network-configuration-from-org
        Category: orgs / network-configurations

    .LINK
        https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#delete-a-hosted-compute-network-configuration-from-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubHostedComputeNetworkConfigurationFromOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveHostedComputeNetworkConfigurationFromOrg')]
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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/settings/network-configurations/{network_configuration_id}'
            OperationId = 'hosted-compute/delete-network-configuration-from-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a hosted compute network configuration from an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
