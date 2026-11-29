function Get-GitHubTeamByName {
<#
    .SYNOPSIS
        Get a team by name

    .DESCRIPTION
        The Get-GitHubTeamByName cmdlet invokes the GET method of the /orgs/{org}/teams/{team_slug} endpoint (Get a team by name)

        Gets a team using the team's 'slug'. To create the 'slug', GitHub replaces special characters in the 'name' string, changes all words to lowercase, and replaces spaces with a '-' separator. For example, '"My TEam N?me"' would become 'my-team-name'.
        [!NOTE]
        You can also specify a team by 'org_id' and 'team_id' using the route 'GET /organizations/{org_id}/team/{team_id}'.

        Endpoint: GET /orgs/{org}/teams/{team_slug}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER TeamSlug
        The slug of the team name.

        Path parameter [ team_slug ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubTeamByName -Org 'github' -TeamSlug 'justice-league'

        Invokes GET /orgs/{org}/teams/{team_slug}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/get-by-name
        Category: teams / teams

    .LINK
        https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#get-a-team-by-name
        https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamByName.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHTeamByName')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TeamSlug,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/teams/{team_slug}'
            OperationId = 'teams/get-by-name'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
