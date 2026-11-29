function Remove-GitHubTeamMembershipForUserLegacy {
<#
    .SYNOPSIS
        Remove team membership for a user (Legacy)

    .DESCRIPTION
        The Remove-GitHubTeamMembershipForUserLegacy cmdlet invokes the DELETE method of the /teams/{team_id}/memberships/{username} endpoint (Remove team membership for a user (Legacy))

        [!WARNING]
        Endpoint closing down notice: This endpoint route is closing down and will be removed from the Teams API. We recommend migrating your existing code to use the new Remove team membership for a user (https://docs.github.com/rest/teams/members#remove-team-membership-for-a-user) endpoint.

        Team synchronization is available for organizations using GitHub Enterprise Cloud. For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

        To remove a membership between a user and a team, the authenticated user must have 'admin' permissions to the team or be an owner of the organization that the team is associated with. Removing team membership does not delete the user, it just removes their membership from the team.
        [!NOTE]
        When you have team synchronization set up for a team with your organization's identity provider (IdP), you will see an error if you attempt to use the API for making changes to the team's membership. If you have access to manage group membership in your IdP, you can manage GitHub team membership through your identity provider, which automatically adds and removes team members in an organization. For more information, see "Synchronizing teams between your identity provider and GitHub (https://docs.github.com/articles/synchronizing-teams-between-your-identity-provider-and-github/)."

        Endpoint: DELETE /teams/{team_id}/memberships/{username}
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
        Remove-GitHubTeamMembershipForUserLegacy -TeamId 1 -Username 'octocat'

        Invokes DELETE /teams/{team_id}/memberships/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/remove-membership-for-user-legacy
        Category: teams / members
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#remove-team-membership-for-a-user-legacy
        https://celerium.github.io/Celerium.GitHub/site/Teams/Remove-GitHubTeamMembershipForUserLegacy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveTeamMembershipForUserLegacy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$TeamId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [string]$Accept
    )

    process {

        Write-Warning 'The DELETE /teams/{team_id}/memberships/{username} endpoint is deprecated by GitHub'

        $PathMap = @{ TeamId = 'team_id'; Username = 'username' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/teams/{team_id}/memberships/{username}'
            OperationId = 'teams/remove-membership-for-user-legacy'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove team membership for a user (Legacy)')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
