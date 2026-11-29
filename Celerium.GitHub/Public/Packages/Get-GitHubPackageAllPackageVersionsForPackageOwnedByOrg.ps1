function Get-GitHubPackageAllPackageVersionsForPackageOwnedByOrg {
<#
    .SYNOPSIS
        List package versions for a package owned by an organization

    .DESCRIPTION
        The Get-GitHubPackageAllPackageVersionsForPackageOwnedByOrg cmdlet invokes the GET method of the /orgs/{org}/packages/{package_type}/{package_name}/versions endpoint (List package versions for a package owned by an organization)

        Lists package versions for a package owned by an organization.

        OAuth app tokens and personal access tokens (classic) need the 'read:packages' scope to use this endpoint. For more information, see "About permissions for GitHub Packages (https://docs.github.com/packages/learn-github-packages/about-permissions-for-github-packages#permissions-for-repository-scoped-packages)."

        Endpoint: GET /orgs/{org}/packages/{package_type}/{package_name}/versions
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

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER State
        The state of the package, either active or deleted.

        Query parameter [ state ]

        Default value: active

        Allowed values:
        'active', 'deleted'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubPackageAllPackageVersionsForPackageOwnedByOrg -Org 'github' -PackageType 'npm' -PackageName '<package_name>'

        Invokes GET /orgs/{org}/packages/{package_type}/{package_name}/versions

    .EXAMPLE
        Get-GitHubPackageAllPackageVersionsForPackageOwnedByOrg -Org 'github' -PackageType 'npm' -PackageName '<package_name>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: packages/get-all-package-versions-for-package-owned-by-org
        Category: packages / packages
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-package-versions-for-a-package-owned-by-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageAllPackageVersionsForPackageOwnedByOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPackageAllPackageVersionsForPackageOwnedByOrg')]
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

        [long]$Page,

        [long]$PerPage,

        [ValidateSet('active', 'deleted')]
        [string]$State,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; PackageType = 'package_type'; PackageName = 'package_name' }
        $QueryMap = @{ Page = 'page'; PerPage = 'per_page'; State = 'state' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/packages/{package_type}/{package_name}/versions'
            OperationId = 'packages/get-all-package-versions-for-package-owned-by-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
