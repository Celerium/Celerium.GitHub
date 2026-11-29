function Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues {
<#
    .SYNOPSIS
        Remove all external custom property values for a property across all organization repositories

    .DESCRIPTION
        The Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues cmdlet invokes the DELETE method of the /orgs/{org}/properties/installations/values/{property_name} endpoint (Remove all external custom property values for a property across all organization repositories)

        Removes all external custom property values for a specified property name across all repositories that belong to an organization.

        To use this endpoint, the authenticated GitHub App must have the 'organization_external_properties_for_repos:write' permission.

        Endpoint: DELETE /orgs/{org}/properties/installations/values/{property_name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PropertyName
        The name of the external custom property

        Path parameter [ property_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues -Org 'github' -PropertyName '<property_name>'

        Invokes DELETE /orgs/{org}/properties/installations/values/{property_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/external-properties-for-repos-delete-organization-values
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#remove-all-external-custom-property-values-for-a-property-across-all-organization-repositories
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationExternalPropertiesForReposDeleteOrganizationValues.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveOrganizationExternalPropertiesForReposDeleteOrganizationValues')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$PropertyName,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; PropertyName = 'property_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/properties/installations/values/{property_name}'
            OperationId = 'orgs/external-properties-for-repos-delete-organization-values'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove all external custom property values for a property across all organization repositories')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
