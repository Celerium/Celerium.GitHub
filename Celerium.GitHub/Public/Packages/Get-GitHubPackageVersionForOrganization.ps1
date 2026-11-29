function Get-GitHubPackageVersionForOrganization {
<#
    .SYNOPSIS
        Get a package version for an organization

    .DESCRIPTION
        The Get-GitHubPackageVersionForOrganization cmdlet invokes the GET method of the /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id} endpoint (Get a package version for an organization)

        Gets a specific package version in an organization.

        OAuth app tokens and personal access tokens (classic) need the 'read:packages' scope to use this endpoint. For more information, see "About permissions for GitHub Packages (https://docs.github.com/packages/learn-github-packages/about-permissions-for-github-packages#permissions-for-repository-scoped-packages)."

        Endpoint: GET /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PackageType
        The type of supported package. Packages in GitHub's Gradle registry have the type 'maven'. Docker images pushed to GitHub's Container registry ('ghcr.io') have the type 'container'. You can use the type 'docker' to find images that were pushed to GitHub's Docker registry ('docker.pkg.github.com'), even if these have now been migrated to the Container registry.

        Path parameter [ package_type ]

        Allowed values:
        'npm', 'maven', 'rubygems', 'docker', 'nuget', 'container'

    .PARAMETER PackageName
        The name of the package.

        Path parameter [ package_name ]

    .PARAMETER PackageVersionId
        Unique identifier of the package version.

        Path parameter [ package_version_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubPackageVersionForOrganization -Org 'github' -PackageType 'npm' -PackageName '<package_name>' -PackageVersionId 1

        Invokes GET /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: packages/get-package-version-for-organization
        Category: packages / packages
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-a-package-version-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageVersionForOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPackageVersionForOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateSet('npm', 'maven', 'rubygems', 'docker', 'nuget', 'container')]
        [string]$PackageType,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$PackageName,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$PackageVersionId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; PackageType = 'package_type'; PackageName = 'package_name'; PackageVersionId = 'package_version_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}'
            OperationId = 'packages/get-package-version-for-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
