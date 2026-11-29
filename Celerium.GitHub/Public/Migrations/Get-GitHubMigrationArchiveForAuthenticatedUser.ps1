function Get-GitHubMigrationArchiveForAuthenticatedUser {
<#
    .SYNOPSIS
        Download a user migration archive

    .DESCRIPTION
        The Get-GitHubMigrationArchiveForAuthenticatedUser cmdlet invokes the GET method of the /user/migrations/{migration_id}/archive endpoint (Download a user migration archive)

        Fetches the URL to download the migration archive as a 'tar.gz' file. Depending on the resources your repository uses, the migration archive can contain JSON files with data for these objects:

        - attachments
        - bases
        - commit\_comments
        - issue\_comments
        - issue\_events
        - issues
        - milestones
        - organizations
        - projects
        - protected\_branches
        - pull\_request\_reviews
        - pull\_requests
        - releases
        - repositories
        - review\_comments
        - schema
        - users

        The archive will also contain an 'attachments' directory that includes all attachment files uploaded to GitHub.com and a 'repositories' directory that contains the repository's Git data.

        Endpoint: GET /user/migrations/{migration_id}/archive
        API version: 2026-03-10

    .PARAMETER MigrationId
        The unique identifier of the migration.

        Path parameter [ migration_id ]

    .PARAMETER OutFile
        The path of the file the downloaded content is saved to. A file info object is returned

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMigrationArchiveForAuthenticatedUser -MigrationId 1

        Invokes GET /user/migrations/{migration_id}/archive

    .EXAMPLE
        Get-GitHubMigrationArchiveForAuthenticatedUser -MigrationId 1 -OutFile '.\download.bin'

        Saves the downloaded content to a file

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/get-archive-for-authenticated-user
        Category: migrations / users
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/migrations/users?apiVersion=2026-03-10#download-a-user-migration-archive
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationArchiveForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMigrationArchiveForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$MigrationId,

        [string]$OutFile,

        [string]$Accept
    )

    process {

        $PathMap = @{ MigrationId = 'migration_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/migrations/{migration_id}/archive'
            OperationId = 'migrations/get-archive-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept', 'OutFile') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
