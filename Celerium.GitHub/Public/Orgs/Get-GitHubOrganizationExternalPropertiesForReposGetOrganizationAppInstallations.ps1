function Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations {
<#
    .SYNOPSIS
        Get registered app installations for external custom properties

    .DESCRIPTION
        The Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations cmdlet invokes the GET method of the /orgs/{org}/properties/installations endpoint (Get registered app installations for external custom properties)

        Gets the registered GitHub App installations used to read and write external custom properties for an organization.

        A GitHub App installation token will only be able to see its own registration info, whereas an authenticated user will be able to see all registrations for the organization.

        To use this endpoint, the authenticated caller must have the 'organization_external_properties_for_repos:admin' permission.

        Endpoint: GET /orgs/{org}/properties/installations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations -Org 'github'

        Invokes GET /orgs/{org}/properties/installations

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/external-properties-for-repos-get-organization-app-installations
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#get-registered-app-installations-for-external-custom-properties
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationExternalPropertiesForReposGetOrganizationAppInstallations.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationExternalPropertiesForReposGetOrganizationAppInstallations')]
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
            Path        = '/orgs/{org}/properties/installations'
            OperationId = 'orgs/external-properties-for-repos-get-organization-app-installations'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
