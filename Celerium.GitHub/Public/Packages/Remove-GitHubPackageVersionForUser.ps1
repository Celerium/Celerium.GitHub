function Remove-GitHubPackageVersionForUser {
<#
    .SYNOPSIS
        Delete package version for a user

    .DESCRIPTION
        The Remove-GitHubPackageVersionForUser cmdlet invokes the DELETE method of the /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id} endpoint (Delete package version for a user)

        Deletes a specific package version for a user. If the package is public and the package version has more than 5,000 downloads, you cannot delete the package version. In this scenario, contact GitHub support for further assistance.

        If the 'package_type' belongs to a GitHub Packages registry that supports granular permissions, the authenticated user must have admin permissions to the package. For the list of these registries, see "About permissions for GitHub Packages (https://docs.github.com/packages/learn-github-packages/about-permissions-for-github-packages#granular-permissions-for-userorganization-scoped-packages)."

        OAuth app tokens and personal access tokens (classic) need the 'read:packages' and 'delete:packages' scopes to use this endpoint. For more information, see "About permissions for GitHub Packages (https://docs.github.com/packages/learn-github-packages/about-permissions-for-github-packages#permissions-for-repository-scoped-packages)."

        Endpoint: DELETE /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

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
        Remove-GitHubPackageVersionForUser -Username 'octocat' -PackageType 'npm' -PackageName '<package_name>' -PackageVersionId 1

        Invokes DELETE /users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: packages/delete-package-version-for-user
        Category: packages / packages
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#delete-package-version-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Packages/Remove-GitHubPackageVersionForUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemovePackageVersionForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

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

        $PathMap = @{ Username = 'username'; PackageType = 'package_type'; PackageName = 'package_name'; PackageVersionId = 'package_version_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}'
            OperationId = 'packages/delete-package-version-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete package version for a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
