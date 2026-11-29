function Get-GitHubTeamMembersInOrg {
<#
    .SYNOPSIS
        List team members

    .DESCRIPTION
        The Get-GitHubTeamMembersInOrg cmdlet invokes the GET method of the /orgs/{org}/teams/{team_slug}/members endpoint (List team members)

        Team members will include the members of child teams.

        Each member includes their 'role' on the team ('member' or 'maintainer') and an 'inherited' flag indicating whether the membership is inherited from a child team ('true') or is a direct membership ('false'). These fields let you read a member's role and direct/inherited status without additional requests.

        To list members in a team, the team must be visible to the authenticated user.
        [!NOTE]
        You can also specify a team by 'org_id' and 'team_id' using the route 'GET /organizations/{org_id}/team/{team_id}/members'.

        Endpoint: GET /orgs/{org}/teams/{team_slug}/members
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER TeamSlug
        The slug of the team name.

        Path parameter [ team_slug ]

    .PARAMETER Role
        Filters members returned by their role in the team.

        Query parameter [ role ]

        Default value: all

        Allowed values:
        'member', 'maintainer', 'all'

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubTeamMembersInOrg -Org 'github' -TeamSlug 'justice-league'

        Invokes GET /orgs/{org}/teams/{team_slug}/members

    .EXAMPLE
        Get-GitHubTeamMembersInOrg -Org 'github' -TeamSlug 'justice-league' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/list-members-in-org
        Category: teams / members

    .LINK
        https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-team-members
        https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembersInOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHTeamMembersInOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TeamSlug,

        [ValidateSet('member', 'maintainer', 'all')]
        [string]$Role,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug' }
        $QueryMap = @{ Role = 'role'; PerPage = 'per_page'; Page = 'page' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/teams/{team_slug}/members'
            OperationId = 'teams/list-members-in-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
