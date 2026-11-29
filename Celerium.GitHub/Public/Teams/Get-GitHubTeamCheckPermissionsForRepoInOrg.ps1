function Get-GitHubTeamCheckPermissionsForRepoInOrg {
<#
    .SYNOPSIS
        Check team permissions for a repository

    .DESCRIPTION
        The Get-GitHubTeamCheckPermissionsForRepoInOrg cmdlet invokes the GET method of the /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo} endpoint (Check team permissions for a repository)

        Checks whether a team has 'admin', 'push', 'maintain', 'triage', or 'pull' permission for a repository. Repositories inherited through a parent team will also be checked.

        You can also get information about the specified repository, including what permissions the team grants on it, by passing the following custom media type (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types/) via the 'application/vnd.github.v3.repository+json' accept header.

        If a team doesn't have permission for the repository, you will receive a '404 Not Found' response status.

        If the repository is private, you must have at least 'read' permission for that repository, and your token must have the 'repo' or 'admin:org' scope. Otherwise, you will receive a '404 Not Found' response status.
        [!NOTE]
        You can also specify a team by 'org_id' and 'team_id' using the route 'GET /organizations/{org_id}/team/{team_id}/repos/{owner}/{repo}'.

        Endpoint: GET /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER TeamSlug
        The slug of the team name.

        Path parameter [ team_slug ]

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
        Get-GitHubTeamCheckPermissionsForRepoInOrg -Org 'github' -TeamSlug 'justice-league' -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/check-permissions-for-repo-in-org
        Category: teams / teams

    .LINK
        https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#check-team-permissions-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamCheckPermissionsForRepoInOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHTeamCheckPermissionsForRepoInOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TeamSlug,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug'; Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}'
            OperationId = 'teams/check-permissions-for-repo-in-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
