function Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinition {
<#
    .SYNOPSIS
        Get a custom property for an organization

    .DESCRIPTION
        The Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinition cmdlet invokes the GET method of the /orgs/{org}/properties/schema/{custom_property_name} endpoint (Get a custom property for an organization)

        Gets a custom property that is defined for an organization.
        Organization members can read these properties.

        Endpoint: GET /orgs/{org}/properties/schema/{custom_property_name}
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
        Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinition -Org 'github' -CustomPropertyName '<custom_property_name>'

        Invokes GET /orgs/{org}/properties/schema/{custom_property_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/custom-properties-for-repos-get-organization-definition
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-a-custom-property-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinition.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationCustomPropertiesForReposGetOrganizationDefinition')]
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
            Method      = 'GET'
            Path        = '/orgs/{org}/properties/schema/{custom_property_name}'
            OperationId = 'orgs/custom-properties-for-repos-get-organization-definition'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
