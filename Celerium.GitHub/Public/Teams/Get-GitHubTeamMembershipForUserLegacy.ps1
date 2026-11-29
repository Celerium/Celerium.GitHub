function Get-GitHubTeamMembershipForUserLegacy {
<#
    .SYNOPSIS
        Get team membership for a user (Legacy)

    .DESCRIPTION
        The Get-GitHubTeamMembershipForUserLegacy cmdlet invokes the GET method of the /teams/{team_id}/memberships/{username} endpoint (Get team membership for a user (Legacy))

        [!WARNING]
        Endpoint closing down notice: This endpoint route is closing down and will be removed from the Teams API. We recommend migrating your existing code to use the new Get team membership for a user (https://docs.github.com/rest/teams/members#get-team-membership-for-a-user) endpoint.

        Team members will include the members of child teams.

        To get a user's membership with a team, the team must be visible to the authenticated user.

        Note:
        The response contains the 'state' of the membership and the member's 'role'.

        The 'role' for organization owners is set to 'maintainer'. For more information about 'maintainer' roles, see Create a team (https://docs.github.com/rest/teams/teams#create-a-team).

        Endpoint: GET /teams/{team_id}/memberships/{username}
        API version: 2026-03-10

    .PARAMETER TeamId
        The unique identifier of the team.

        Path parameter [ team_id ]

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubTeamMembershipForUserLegacy -TeamId 1 -Username 'octocat'

        Invokes GET /teams/{team_id}/memberships/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/get-membership-for-user-legacy
        Category: teams / members
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-membership-for-a-user-legacy
        https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembershipForUserLegacy.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHTeamMembershipForUserLegacy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$TeamId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [string]$Accept
    )

    process {

        Write-Warning 'The GET /teams/{team_id}/memberships/{username} endpoint is deprecated by GitHub'

        $PathMap = @{ TeamId = 'team_id'; Username = 'username' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/teams/{team_id}/memberships/{username}'
            OperationId = 'teams/get-membership-for-user-legacy'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
