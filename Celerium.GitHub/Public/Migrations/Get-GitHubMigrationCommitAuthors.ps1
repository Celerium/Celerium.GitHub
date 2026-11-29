function Get-GitHubMigrationCommitAuthors {
<#
    .SYNOPSIS
        Get commit authors

    .DESCRIPTION
        The Get-GitHubMigrationCommitAuthors cmdlet invokes the GET method of the /repos/{owner}/{repo}/import/authors endpoint (Get commit authors)

        Each type of source control system represents authors in a different way. For example, a Git commit author has a display name and an email address, but a Subversion commit author just has a username. The GitHub Importer will make the author information valid, but the author might not be correct. For example, it will change the bare Subversion username 'hubot' into something like 'hubot <hubot@12341234-abab-fefe-8787-fedcba987654>'.

        This endpoint and the Map a commit author (https://docs.github.com/rest/migrations/source-imports#map-a-commit-author) endpoint allow you to provide correct Git author information.
        [!WARNING]
        Endpoint closing down notice: Due to very low levels of usage and available alternatives, this endpoint is closing down and will no longer be available from 00:00 UTC on April 12, 2024. For more details and alternatives, see the changelog (https://gh.io/source-imports-api-deprecation).

        Endpoint: GET /repos/{owner}/{repo}/import/authors
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Since
        A user ID. Only return users with an ID greater than this ID.

        Query parameter [ since ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMigrationCommitAuthors -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/import/authors

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: migrations/get-commit-authors
        Category: migrations / source-imports
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/migrations/source-imports?apiVersion=2026-03-10#get-commit-authors
        https://celerium.github.io/Celerium.GitHub/site/Migrations/Get-GitHubMigrationCommitAuthors.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMigrationCommitAuthors')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [long]$Since,

        [string]$Accept
    )

    process {

        Write-Warning 'The GET /repos/{owner}/{repo}/import/authors endpoint is deprecated by GitHub'

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Since = 'since' }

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
            Path        = '/repos/{owner}/{repo}/import/authors'
            OperationId = 'migrations/get-commit-authors'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
