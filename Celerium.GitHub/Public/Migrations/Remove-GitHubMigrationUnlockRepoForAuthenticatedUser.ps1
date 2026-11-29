function Remove-GitHubMigrationUnlockRepoForAuthenticatedUser {
<#
    .SYNOPSIS
        Unlock a user repository

    .DESCRIPTION
        The Remove-GitHubMigrationUnlockRepoForAuthenticatedUser cmdlet invokes the DELETE method of the /user/migrations/{migration_id}/repos/{repo_name}/lock endpoint (Unlock a user repository)

        Unlocks a repository. You can lock repositories when you start a user migration (https://docs.github.com/rest/migrations/users#start-a-user-migration). Once the migration is complete you can unlock each repository to begin using it again or delete the repository (https://docs.github.com/rest/repos/repos#delete-a-repository) if you no longer need the source data. Returns a status of '404 Not Found' if the repository is not locked.

        Endpoint: DELETE /user/migrations/{migration_id}/repos/{repo_name}/lock
        API version: 2026-03-10

    .PARAMETER MigrationId
        The unique identifier of the migration.

        Path parameter [ migration_id ]

    .PARAMETER RepoName
        repo_name parameter

        Path parameter [ repo_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubMigrationUnlockRepoForAuthenticatedUser -MigrationId 1 -RepoName '<repo_name>'

        Invokes DELETE /user/migrations/{migration_id}/repos/{repo_name}/lock

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/unlock-repo-for-authenticated-user
        Category: migrations / users
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#unlock-a-user-repository
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Remove-GitHubMigrationUnlockRepoForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveMigrationUnlockRepoForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$MigrationId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$RepoName,

        [string]$Accept
    )

    process {

        $PathMap = @{ MigrationId = 'migration_id'; RepoName = 'repo_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/user/migrations/{migration_id}/repos/{repo_name}/lock'
            OperationId = 'migrations/unlock-repo-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Unlock a user repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
