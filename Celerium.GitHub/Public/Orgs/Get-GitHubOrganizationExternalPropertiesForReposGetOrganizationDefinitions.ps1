function Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationDefinitions {
<#
    .SYNOPSIS
        Get all external custom properties for a GitHub App installation in an organization

    .DESCRIPTION
        The Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationDefinitions cmdlet invokes the GET method of the /orgs/{org}/properties/installations/schema endpoint (Get all external custom properties for a GitHub App installation in an organization)

        Gets all external custom properties defined for the authenticated GitHub App installation on an organization.

        To use this endpoint, the authenticated GitHub App must have the 'organization_external_properties_for_repos:read' permission.

        Endpoint: GET /orgs/{org}/properties/installations/schema
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationDefinitions -Org 'github'

        Invokes GET /orgs/{org}/properties/installations/schema

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/external-properties-for-repos-get-organization-definitions
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-all-external-custom-properties-for-a-github-app-installation-in-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationDefinitions.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationExternalPropertiesForReposGetOrganizationDefinitions')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/properties/installations/schema'
            OperationId = 'orgs/external-properties-for-repos-get-organization-definitions'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
