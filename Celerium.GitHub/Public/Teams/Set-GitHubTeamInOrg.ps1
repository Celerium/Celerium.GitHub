function Set-GitHubTeamInOrg {
<#
    .SYNOPSIS
        Update a team

    .DESCRIPTION
        The Set-GitHubTeamInOrg cmdlet invokes the PATCH method of the /orgs/{org}/teams/{team_slug} endpoint (Update a team)

        To edit a team, the authenticated user must either be an organization owner or a team maintainer.
        [!NOTE]
        You can also specify a team by 'org_id' and 'team_id' using the route 'PATCH /organizations/{org_id}/team/{team_id}'.

        Endpoint: PATCH /orgs/{org}/teams/{team_slug}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER TeamSlug
        The slug of the team name.

        Path parameter [ team_slug ]

    .PARAMETER Name
        The name of the team.

    .PARAMETER Description
        The description of the team.

    .PARAMETER Privacy
        The level of privacy this team should have. Editing teams without specifying this parameter leaves 'privacy' intact. When a team is nested, the 'privacy' for parent teams cannot be 'secret'. The options are:
        For a non-nested team:
        - 'secret' - only visible to organization owners and members of this team.
        - 'closed' - visible to all members of this organization.
        For a parent or child team:
        - 'closed' - visible to all members of this organization.

        Allowed values:
        'secret', 'closed'

    .PARAMETER NotificationSetting
        The notification setting the team has chosen. Editing teams without specifying this parameter leaves 'notification_setting' intact. The options are:
        - 'notifications_enabled' - team members receive notifications when the team is @mentioned.
        - 'notifications_disabled' - no one receives notifications.

        Body property [ notification_setting ]

        Allowed values:
        'notifications_enabled', 'notifications_disabled'

    .PARAMETER Permission
        Closing down notice. The permission that new repositories will be added to the team with when none is specified.

        Default value: pull

        Allowed values:
        'pull', 'push', 'admin'

    .PARAMETER ParentTeamId
        The ID of a team to set as the parent team.

        Body property [ parent_team_id ]

    .PARAMETER ParentTeamSlug
        The slug of a team to set as the parent team. Ignored when 'parent_team_id' is also provided.

        Body property [ parent_team_slug ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubTeamInOrg -Org 'github' -TeamSlug 'justice-league'

        Invokes PATCH /orgs/{org}/teams/{team_slug}

    .EXAMPLE
        Set-GitHubTeamInOrg -Org 'github' -TeamSlug 'justice-league' -Body @{ name = 'new team name' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/update-in-org
        Category: teams / teams

    .LINK
        https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#update-a-team
        https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamInOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetTeamInOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TeamSlug,

        [string]$Name,

        [string]$Description,

        [ValidateSet('secret', 'closed')]
        [string]$Privacy,

        [ValidateSet('notifications_enabled', 'notifications_disabled')]
        [string]$NotificationSetting,

        [ValidateSet('pull', 'push', 'admin')]
        [string]$Permission,

        [long]$ParentTeamId,

        [string]$ParentTeamSlug,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug' }
        $BodyMap = @{ Name = 'name'; Description = 'description'; Privacy = 'privacy'; NotificationSetting = 'notification_setting'; Permission = 'permission'; ParentTeamId = 'parent_team_id'; ParentTeamSlug = 'parent_team_slug' }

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
            Method      = 'PATCH'
            Path        = '/orgs/{org}/teams/{team_slug}'
            OperationId = 'teams/update-in-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a team')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
