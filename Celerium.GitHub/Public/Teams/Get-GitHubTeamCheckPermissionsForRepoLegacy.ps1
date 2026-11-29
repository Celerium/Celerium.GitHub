function Get-GitHubTeamCheckPermissionsForRepoLegacy {
<#
    .SYNOPSIS
        Check team permissions for a repository (Legacy)

    .DESCRIPTION
        The Get-GitHubTeamCheckPermissionsForRepoLegacy cmdlet invokes the GET method of the /teams/{team_id}/repos/{owner}/{repo} endpoint (Check team permissions for a repository (Legacy))

        [!WARNING]
        Endpoint closing down notice: This endpoint route is closing down and will be removed from the Teams API. We recommend migrating your existing code to use the new Check team permissions for a repository (https://docs.github.com/rest/teams/teams#check-team-permissions-for-a-repository) endpoint.
        [!NOTE]
        Repositories inherited through a parent team will also be checked.

        You can also get information about the specified repository, including what permissions the team grants on it, by passing the following custom media type (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types/) via the 'Accept' header:

        Endpoint: GET /teams/{team_id}/repos/{owner}/{repo}
        API version: 2026-03-10

    .PARAMETER TeamId
        The unique identifier of the team.

        Path parameter [ team_id ]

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
        Get-GitHubTeamCheckPermissionsForRepoLegacy -TeamId 1 -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /teams/{team_id}/repos/{owner}/{repo}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/check-permissions-for-repo-legacy
        Category: teams / teams
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#check-team-permissions-for-a-repository-legacy
        https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamCheckPermissionsForRepoLegacy.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHTeamCheckPermissionsForRepoLegacy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$TeamId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        Write-Warning 'The GET /teams/{team_id}/repos/{owner}/{repo} endpoint is deprecated by GitHub'

        $PathMap = @{ TeamId = 'team_id'; Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/teams/{team_id}/repos/{owner}/{repo}'
            OperationId = 'teams/check-permissions-for-repo-legacy'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
