function Get-GitHubPackageAllPackageVersionsForPackageOwnedByUser {
<#
    .SYNOPSIS
        List package versions for a package owned by a user

    .DESCRIPTION
        The Get-GitHubPackageAllPackageVersionsForPackageOwnedByUser cmdlet invokes the GET method of the /users/{username}/packages/{package_type}/{package_name}/versions endpoint (List package versions for a package owned by a user)

        Lists package versions for a public package owned by a specified user.

        OAuth app tokens and personal access tokens (classic) need the 'read:packages' scope to use this endpoint. For more information, see "About permissions for GitHub Packages (https://docs.github.com/packages/learn-github-packages/about-permissions-for-github-packages#permissions-for-repository-scoped-packages)."

        Endpoint: GET /users/{username}/packages/{package_type}/{package_name}/versions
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubPackageAllPackageVersionsForPackageOwnedByUser -Username 'octocat' -PackageType 'npm' -PackageName '<package_name>'

        Invokes GET /users/{username}/packages/{package_type}/{package_name}/versions

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: packages/get-all-package-versions-for-package-owned-by-user
        Category: packages / packages
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#list-package-versions-for-a-package-owned-by-a-user
        https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageAllPackageVersionsForPackageOwnedByUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPackageAllPackageVersionsForPackageOwnedByUser')]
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

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; PackageType = 'package_type'; PackageName = 'package_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/users/{username}/packages/{package_type}/{package_name}/versions'
            OperationId = 'packages/get-all-package-versions-for-package-owned-by-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
