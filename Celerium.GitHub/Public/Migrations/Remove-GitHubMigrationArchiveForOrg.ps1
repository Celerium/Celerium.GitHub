function Remove-GitHubMigrationArchiveForOrg {
<#
    .SYNOPSIS
        Delete an organization migration archive

    .DESCRIPTION
        The Remove-GitHubMigrationArchiveForOrg cmdlet invokes the DELETE method of the /orgs/{org}/migrations/{migration_id}/archive endpoint (Delete an organization migration archive)

        Deletes a previous migration archive. Migration archives are automatically deleted after seven days.

        Endpoint: DELETE /orgs/{org}/migrations/{migration_id}/archive
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER MigrationId
        The unique identifier of the migration.

        Path parameter [ migration_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubMigrationArchiveForOrg -Org 'github' -MigrationId 1

        Invokes DELETE /orgs/{org}/migrations/{migration_id}/archive

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/delete-archive-for-org
        Category: migrations / orgs
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#delete-an-organization-migration-archive
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Remove-GitHubMigrationArchiveForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveMigrationArchiveForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$MigrationId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; MigrationId = 'migration_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/migrations/{migration_id}/archive'
            OperationId = 'migrations/delete-archive-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an organization migration archive')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
