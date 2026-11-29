function Get-GitHubHostedComputeNetworkSettingsForOrg {
<#
    .SYNOPSIS
        Get a hosted compute network settings resource for an organization

    .DESCRIPTION
        The Get-GitHubHostedComputeNetworkSettingsForOrg cmdlet invokes the GET method of the /orgs/{org}/settings/network-settings/{network_settings_id} endpoint (Get a hosted compute network settings resource for an organization)

        Gets a hosted compute network settings resource configured for an organization.

        OAuth app tokens and personal access tokens (classic) need the 'read:network_configurations' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/settings/network-settings/{network_settings_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER NetworkSettingsId
        Unique identifier of the hosted compute network settings.

        Path parameter [ network_settings_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubHostedComputeNetworkSettingsForOrg -Org 'github' -NetworkSettingsId '<network_settings_id>'

        Invokes GET /orgs/{org}/settings/network-settings/{network_settings_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: hosted-compute/get-network-settings-for-org
        Category: orgs / network-configurations

    .LINK
        https://docs.github.com/rest/orgs/network-configurations?apiVersion=2026-03-10#get-a-hosted-compute-network-settings-resource-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubHostedComputeNetworkSettingsForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHHostedComputeNetworkSettingsForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$NetworkSettingsId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; NetworkSettingsId = 'network_settings_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/settings/network-settings/{network_settings_id}'
            OperationId = 'hosted-compute/get-network-settings-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
