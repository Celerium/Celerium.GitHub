function Get-GitHubPackageDockerMigrationConflictingPackagesForAuthenticatedUser {
<#
    .SYNOPSIS
        Get list of conflicting packages during Docker migration for authenticated-user

    .DESCRIPTION
        The Get-GitHubPackageDockerMigrationConflictingPackagesForAuthenticatedUser cmdlet invokes the GET method of the /user/docker/conflicts endpoint (Get list of conflicting packages during Docker migration for authenticated-user)

        Lists all packages that are owned by the authenticated user within the user's namespace, and that encountered a conflict during a Docker migration.

        OAuth app tokens and personal access tokens (classic) need the 'read:packages' scope to use this endpoint.

        Endpoint: GET /user/docker/conflicts
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubPackageDockerMigrationConflictingPackagesForAuthenticatedUser

        Invokes GET /user/docker/conflicts

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: packages/list-docker-migration-conflicting-packages-for-authenticated-user
        Category: packages / packages
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageDockerMigrationConflictingPackagesForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPackageDockerMigrationConflictingPackagesForAuthenticatedUser')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/docker/conflicts'
            OperationId = 'packages/list-docker-migration-conflicting-packages-for-authenticated-user'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
