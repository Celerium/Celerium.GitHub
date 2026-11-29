function Get-GitHubPackageDockerMigrationConflictingPackagesForUser {
<#
    .SYNOPSIS
        Get list of conflicting packages during Docker migration for user

    .DESCRIPTION
        The Get-GitHubPackageDockerMigrationConflictingPackagesForUser cmdlet invokes the GET method of the /users/{username}/docker/conflicts endpoint (Get list of conflicting packages during Docker migration for user)

        Lists all packages that are in a specific user's namespace, that the requesting user has access to, and that encountered a conflict during Docker migration.

        OAuth app tokens and personal access tokens (classic) need the 'read:packages' scope to use this endpoint.

        Endpoint: GET /users/{username}/docker/conflicts
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubPackageDockerMigrationConflictingPackagesForUser -Username 'octocat'

        Invokes GET /users/{username}/docker/conflicts

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: packages/list-docker-migration-conflicting-packages-for-user
        Category: packages / packages
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-user
        https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageDockerMigrationConflictingPackagesForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPackageDockerMigrationConflictingPackagesForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/users/{username}/docker/conflicts'
            OperationId = 'packages/list-docker-migration-conflicting-packages-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
