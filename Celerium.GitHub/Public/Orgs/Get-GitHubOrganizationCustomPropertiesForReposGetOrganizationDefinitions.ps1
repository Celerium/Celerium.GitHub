function Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions {
<#
    .SYNOPSIS
        Get all custom properties for an organization

    .DESCRIPTION
        The Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions cmdlet invokes the GET method of the /orgs/{org}/properties/schema endpoint (Get all custom properties for an organization)

        Gets all custom properties defined for an organization.
        Organization members can read these properties.

        Endpoint: GET /orgs/{org}/properties/schema
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions -Org 'github'

        Invokes GET /orgs/{org}/properties/schema

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/custom-properties-for-repos-get-organization-definitions
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-all-custom-properties-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationDefinitions.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationCustomPropertiesForReposGetOrganizationDefinitions')]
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
            Path        = '/orgs/{org}/properties/schema'
            OperationId = 'orgs/custom-properties-for-repos-get-organization-definitions'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
