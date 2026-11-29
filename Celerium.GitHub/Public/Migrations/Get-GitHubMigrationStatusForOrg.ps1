function Get-GitHubMigrationStatusForOrg {
<#
    .SYNOPSIS
        Get an organization migration status

    .DESCRIPTION
        The Get-GitHubMigrationStatusForOrg cmdlet invokes the GET method of the /orgs/{org}/migrations/{migration_id} endpoint (Get an organization migration status)

        Fetches the status of a migration.

        The 'state' of a migration can be one of the following values:

        - 'pending', which means the migration hasn't started yet.
        - 'exporting', which means the migration is in progress.
        - 'exported', which means the migration finished successfully.
        - 'failed', which means the migration failed.

        Endpoint: GET /orgs/{org}/migrations/{migration_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER MigrationId
        The unique identifier of the migration.

        Path parameter [ migration_id ]

    .PARAMETER Exclude
        Exclude attributes from the API response to improve performance

        Query parameter [ exclude ]

        Allowed values:
        'repositories'

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMigrationStatusForOrg -Org 'github' -MigrationId 1

        Invokes GET /orgs/{org}/migrations/{migration_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/get-status-for-org
        Category: migrations / orgs
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#get-an-organization-migration-status
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationStatusForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMigrationStatusForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$MigrationId,

        [ValidateSet('repositories')]
        [string[]]$Exclude,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; MigrationId = 'migration_id' }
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
            Path        = '/orgs/{org}/migrations/{migration_id}'
            OperationId = 'migrations/get-status-for-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
