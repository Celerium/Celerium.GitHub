function Remove-GitHubMigrationUnlockRepoForOrg {
<#
    .SYNOPSIS
        Unlock an organization repository

    .DESCRIPTION
        The Remove-GitHubMigrationUnlockRepoForOrg cmdlet invokes the DELETE method of the /orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock endpoint (Unlock an organization repository)

        Unlocks a repository that was locked for migration. You should unlock each migrated repository and delete them (https://docs.github.com/rest/repos/repos#delete-a-repository) when the migration is complete and you no longer need the source data.

        Endpoint: DELETE /orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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
        Remove-GitHubMigrationUnlockRepoForOrg -Org 'github' -MigrationId 1 -RepoName '<repo_name>'

        Invokes DELETE /orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/unlock-repo-for-org
        Category: migrations / orgs
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#unlock-an-organization-repository
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Remove-GitHubMigrationUnlockRepoForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveMigrationUnlockRepoForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$MigrationId,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$RepoName,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; MigrationId = 'migration_id'; RepoName = 'repo_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock'
            OperationId = 'migrations/unlock-repo-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Unlock an organization repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
