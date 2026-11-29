function Set-GitHubTeamAddOrUpdateMembershipForUserInOrg {
<#
    .SYNOPSIS
        Add or update team membership for a user

    .DESCRIPTION
        The Set-GitHubTeamAddOrUpdateMembershipForUserInOrg cmdlet invokes the PUT method of the /orgs/{org}/teams/{team_slug}/memberships/{username} endpoint (Add or update team membership for a user)

        Adds an organization member to a team. An authenticated organization owner or team maintainer can add organization members to a team.

        Team synchronization is available for organizations using GitHub Enterprise Cloud. For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.
        [!NOTE]
        When you have team synchronization set up for a team with your organization's identity provider (IdP), you will see an error if you attempt to use the API for making changes to the team's membership. If you have access to manage group membership in your IdP, you can manage GitHub team membership through your identity provider, which automatically adds and removes team members in an organization. For more information, see "Synchronizing teams between your identity provider and GitHub (https://docs.github.com/articles/synchronizing-teams-between-your-identity-provider-and-github/)."

        An organization owner can add someone who is not part of the team's organization to a team. When an organization owner adds someone to a team who is not an organization member, this endpoint will send an invitation to the person via email. This newly-created membership will be in the "pending" state until the person accepts the invitation, at which point the membership will transition to the "active" state and the user will be added as a member of the team.

        If the user is already a member of the team, this endpoint will update the role of the team member's role. To update the membership of a team member, the authenticated user must be an organization owner or a team maintainer.
        [!NOTE]
        You can also specify a team by 'org_id' and 'team_id' using the route 'PUT /organizations/{org_id}/team/{team_id}/memberships/{username}'.

        Endpoint: PUT /orgs/{org}/teams/{team_slug}/memberships/{username}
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

    .PARAMETER Role
        The role that this user should have in the team.

        Default value: member

        Allowed values:
        'member', 'maintainer'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubTeamAddOrUpdateMembershipForUserInOrg -Org 'github' -TeamSlug 'justice-league' -Username 'octocat'

        Invokes PUT /orgs/{org}/teams/{team_slug}/memberships/{username}

    .EXAMPLE
        Set-GitHubTeamAddOrUpdateMembershipForUserInOrg -Org 'github' -TeamSlug 'justice-league' -Username 'octocat' -Body @{ role = 'member' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/add-or-update-membership-for-user-in-org
        Category: teams / members

    .LINK
        https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#add-or-update-team-membership-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamAddOrUpdateMembershipForUserInOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetTeamAddOrUpdateMembershipForUserInOrg')]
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

        [ValidateSet('member', 'maintainer')]
        [string]$Role,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug'; Username = 'username' }
        $BodyMap = @{ Role = 'role' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/orgs/{org}/teams/{team_slug}/memberships/{username}'
            OperationId = 'teams/add-or-update-membership-for-user-in-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Add or update team membership for a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
