function Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization {
<#
    .SYNOPSIS
        Get list of conflicting packages during Docker migration for organization

    .DESCRIPTION
        The Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization cmdlet invokes the GET method of the /orgs/{org}/docker/conflicts endpoint (Get list of conflicting packages during Docker migration for organization)

        Lists all packages that are in a specific organization, are readable by the requesting user, and that encountered a conflict during a Docker migration.

        OAuth app tokens and personal access tokens (classic) need the 'read:packages' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/docker/conflicts
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization -Org 'github'

        Invokes GET /orgs/{org}/docker/conflicts

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: packages/list-docker-migration-conflicting-packages-for-organization
        Category: packages / packages
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/packages/packages?apiVersion=2026-03-10#get-list-of-conflicting-packages-during-docker-migration-for-organization
        https://celerium.github.io/Celerium.GitHub/site/Packages/Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPackageDockerMigrationConflictingPackagesForOrganization')]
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
            Path        = '/orgs/{org}/docker/conflicts'
            OperationId = 'packages/list-docker-migration-conflicting-packages-for-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
