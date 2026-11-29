function New-GitHubPackageRestorePackageVersionForOrg {
<#
    .SYNOPSIS
        Restore package version for an organization

    .DESCRIPTION
        The New-GitHubPackageRestorePackageVersionForOrg cmdlet invokes the POST method of the /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore endpoint (Restore package version for an organization)

        Restores a specific package version in an organization.

        You can restore a deleted package under the following conditions:
        - The package was deleted within the last 30 days.
        - The same package namespace and version is still available and not reused for a new package. If the same package namespace is not available, you will not be able to restore your package. In this scenario, to restore the deleted package, you must delete the new package that uses the deleted package's namespace first.

        The authenticated user must have admin permissions in the organization to use this endpoint. If the 'package_type' belongs to a GitHub Packages registry that supports granular permissions, the authenticated user must also have admin permissions to the package. For the list of these registries, see "About permissions for GitHub Packages (https://docs.github.com/packages/learn-github-packages/about-permissions-for-github-packages#granular-permissions-for-userorganization-scoped-packages)."

        OAuth app tokens and personal access tokens (classic) need the 'read:packages' and 'write:packages' scopes to use this endpoint. For more information, see "About permissions for GitHub Packages (https://docs.github.com/packages/learn-github-packages/about-permissions-for-github-packages#permissions-for-repository-scoped-packages)."

        Endpoint: POST /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore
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
        New-GitHubPackageRestorePackageVersionForOrg -Org 'github' -PackageType 'npm' -PackageName '<package_name>' -PackageVersionId 1

        Invokes POST /orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: packages/restore-package-version-for-org
        Category: packages / packages
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#restore-package-version-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Packages/New-GitHubPackageRestorePackageVersionForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewPackageRestorePackageVersionForOrg')]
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
            Method      = 'POST'
            Path        = '/orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore'
            OperationId = 'packages/restore-package-version-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Restore package version for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
