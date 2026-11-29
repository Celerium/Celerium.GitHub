function Get-GitHubMigrationStatusForAuthenticatedUser {
<#
    .SYNOPSIS
        Get a user migration status

    .DESCRIPTION
        The Get-GitHubMigrationStatusForAuthenticatedUser cmdlet invokes the GET method of the /user/migrations/{migration_id} endpoint (Get a user migration status)

        Fetches a single user migration. The response includes the 'state' of the migration, which can be one of the following values:

        - 'pending' - the migration hasn't started yet.
        - 'exporting' - the migration is in progress.
        - 'exported' - the migration finished successfully.
        - 'failed' - the migration failed.

        Once the migration has been 'exported' you can download the migration archive (https://docs.github.com/rest/migrations/users#download-a-user-migration-archive).

        Endpoint: GET /user/migrations/{migration_id}
        API version: 2026-03-10

    .PARAMETER MigrationId
        The unique identifier of the migration.

        Path parameter [ migration_id ]

    .PARAMETER Exclude
        The exclude value of the request

        Query parameter [ exclude ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMigrationStatusForAuthenticatedUser -MigrationId 1

        Invokes GET /user/migrations/{migration_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/get-status-for-authenticated-user
        Category: migrations / users
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#get-a-user-migration-status
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationStatusForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMigrationStatusForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$MigrationId,

        [string[]]$Exclude,

        [string]$Accept
    )

    process {

        $PathMap = @{ MigrationId = 'migration_id' }
        $QueryMap = @{ Exclude = 'exclude' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/migrations/{migration_id}'
            OperationId = 'migrations/get-status-for-authenticated-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
