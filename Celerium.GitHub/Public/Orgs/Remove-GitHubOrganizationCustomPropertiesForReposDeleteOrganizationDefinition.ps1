function Remove-GitHubOrganizationCustomPropertiesForReposDeleteOrganizationDefinition {
<#
    .SYNOPSIS
        Remove a custom property for an organization

    .DESCRIPTION
        The Remove-GitHubOrganizationCustomPropertiesForReposDeleteOrganizationDefinition cmdlet invokes the DELETE method of the /orgs/{org}/properties/schema/{custom_property_name} endpoint (Remove a custom property for an organization)

        Removes a custom property that is defined for an organization.

        To use this endpoint, the authenticated user must be one of:
        - An administrator for the organization.
        - A user, or a user on a team, with the fine-grained permission of 'custom_properties_org_definitions_manager' in the organization.

        Endpoint: DELETE /orgs/{org}/properties/schema/{custom_property_name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER CustomPropertyName
        The custom property name

        Path parameter [ custom_property_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubOrganizationCustomPropertiesForReposDeleteOrganizationDefinition -Org 'github' -CustomPropertyName '<custom_property_name>'

        Invokes DELETE /orgs/{org}/properties/schema/{custom_property_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/custom-properties-for-repos-delete-organization-definition
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#remove-a-custom-property-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationCustomPropertiesForReposDeleteOrganizationDefinition.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveOrganizationCustomPropertiesForReposDeleteOrganizationDefinition')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$CustomPropertyName,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; CustomPropertyName = 'custom_property_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/properties/schema/{custom_property_name}'
            OperationId = 'orgs/custom-properties-for-repos-delete-organization-definition'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove a custom property for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
