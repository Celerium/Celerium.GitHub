function Get-GitHubTeamMemberLegacy {
<#
    .SYNOPSIS
        Get team member (Legacy)

    .DESCRIPTION
        The Get-GitHubTeamMemberLegacy cmdlet invokes the GET method of the /teams/{team_id}/members/{username} endpoint (Get team member (Legacy))

        The "Get team member" endpoint (described below) is closing down.

        We recommend using the Get team membership for a user (https://docs.github.com/rest/teams/members#get-team-membership-for-a-user) endpoint instead. It allows you to get both active and pending memberships.

        To list members in a team, the team must be visible to the authenticated user.

        Endpoint: GET /teams/{team_id}/members/{username}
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
        Get-GitHubTeamMemberLegacy -TeamId 1 -Username 'octocat'

        Invokes GET /teams/{team_id}/members/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/get-member-legacy
        Category: teams / members
        Deprecated: this endpoint is deprecated by GitHub
        Boolean endpoint: returns $true for a 204 response & $false for a 404 response

    .LINK
        https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-member-legacy
        https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMemberLegacy.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHTeamMemberLegacy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$TeamId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [string]$Accept
    )

    process {

        Write-Warning 'The GET /teams/{team_id}/members/{username} endpoint is deprecated by GitHub'

        $PathMap = @{ TeamId = 'team_id'; Username = 'username' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/teams/{team_id}/members/{username}'
            OperationId = 'teams/get-member-legacy'
            PathParameters = $PathValues
            StatusCodeAsBoolean = $true
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
