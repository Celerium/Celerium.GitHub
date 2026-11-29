function Get-GitHubTeamMembershipForUserInOrg {
<#
    .SYNOPSIS
        Get team membership for a user

    .DESCRIPTION
        The Get-GitHubTeamMembershipForUserInOrg cmdlet invokes the GET method of the /orgs/{org}/teams/{team_slug}/memberships/{username} endpoint (Get team membership for a user)

        Team members will include the members of child teams.

        To get a user's membership with a team, the team must be visible to the authenticated user.
        [!NOTE]
        You can also specify a team by 'org_id' and 'team_id' using the route 'GET /organizations/{org_id}/team/{team_id}/memberships/{username}'.
        [!NOTE]
        The response contains the 'state' of the membership and the member's 'role'.

        The 'role' for organization owners is set to 'maintainer'. For more information about 'maintainer' roles, see Create a team (https://docs.github.com/rest/teams/teams#create-a-team).

        Endpoint: GET /orgs/{org}/teams/{team_slug}/memberships/{username}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER TeamSlug
        The slug of the team name.

        Path parameter [ team_slug ]

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubTeamMembershipForUserInOrg -Org 'github' -TeamSlug 'justice-league' -Username 'octocat'

        Invokes GET /orgs/{org}/teams/{team_slug}/memberships/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/get-membership-for-user-in-org
        Category: teams / members

    .LINK
        https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-membership-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembershipForUserInOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHTeamMembershipForUserInOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TeamSlug,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug'; Username = 'username' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/teams/{team_slug}/memberships/{username}'
            OperationId = 'teams/get-membership-for-user-in-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
