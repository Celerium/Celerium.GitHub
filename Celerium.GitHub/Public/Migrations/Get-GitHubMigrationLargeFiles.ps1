function Get-GitHubMigrationLargeFiles {
<#
    .SYNOPSIS
        Get large files

    .DESCRIPTION
        The Get-GitHubMigrationLargeFiles cmdlet invokes the GET method of the /repos/{owner}/{repo}/import/large_files endpoint (Get large files)

        List files larger than 100MB found during the import
        [!WARNING]
        Endpoint closing down notice: Due to very low levels of usage and available alternatives, this endpoint is closing down and will no longer be available from 00:00 UTC on April 12, 2024. For more details and alternatives, see the changelog (https://gh.io/source-imports-api-deprecation).

        Endpoint: GET /repos/{owner}/{repo}/import/large_files
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMigrationLargeFiles -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/import/large_files

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/get-large-files
        Category: migrations / source-imports
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#get-large-files
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationLargeFiles.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMigrationLargeFiles')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        Write-Warning 'The GET /repos/{owner}/{repo}/import/large_files endpoint is deprecated by GitHub'

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/import/large_files'
            OperationId = 'migrations/get-large-files'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
