function Get-GitHubMigrationDownloadArchiveForOrg {
<#
    .SYNOPSIS
        Download an organization migration archive

    .DESCRIPTION
        The Get-GitHubMigrationDownloadArchiveForOrg cmdlet invokes the GET method of the /orgs/{org}/migrations/{migration_id}/archive endpoint (Download an organization migration archive)

        Fetches the URL to a migration archive.

        Endpoint: GET /orgs/{org}/migrations/{migration_id}/archive
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER MigrationId
        The unique identifier of the migration.

        Path parameter [ migration_id ]

    .PARAMETER OutFile
        The path of the file the downloaded content is saved to. A file info object is returned

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMigrationDownloadArchiveForOrg -Org 'github' -MigrationId 1

        Invokes GET /orgs/{org}/migrations/{migration_id}/archive

    .EXAMPLE
        Get-GitHubMigrationDownloadArchiveForOrg -Org 'github' -MigrationId 1 -OutFile '.\download.bin'

        Saves the downloaded content to a file

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/download-archive-for-org
        Category: migrations / orgs
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/migrations/orgs?apiVersion=2026-03-10#download-an-organization-migration-archive
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationDownloadArchiveForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMigrationDownloadArchiveForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$MigrationId,

        [string]$OutFile,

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
            Method      = 'GET'
            Path        = '/orgs/{org}/migrations/{migration_id}/archive'
            OperationId = 'migrations/download-archive-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept', 'OutFile') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
