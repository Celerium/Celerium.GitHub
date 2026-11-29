function Set-GitHubTeamLegacy {
<#
    .SYNOPSIS
        Update a team (Legacy)

    .DESCRIPTION
        The Set-GitHubTeamLegacy cmdlet invokes the PATCH method of the /teams/{team_id} endpoint (Update a team (Legacy))

        [!WARNING]
        Endpoint closing down notice: This endpoint route is closing down and will be removed from the Teams API. We recommend migrating your existing code to use the new Update a team (https://docs.github.com/rest/teams/teams#update-a-team) endpoint.

        To edit a team, the authenticated user must either be an organization owner or a team maintainer.
        [!NOTE]
        With nested teams, the 'privacy' for parent teams cannot be 'secret'.

        Endpoint: PATCH /teams/{team_id}
        API version: 2026-03-10

    .PARAMETER TeamId
        The unique identifier of the team.

        Path parameter [ team_id ]

    .PARAMETER Name
        The name of the team.

        Required unless -Body is used

    .PARAMETER Description
        The description of the team.

    .PARAMETER Privacy
        The level of privacy this team should have. Editing teams without specifying this parameter leaves 'privacy' intact. The options are:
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
        Set-GitHubTeamLegacy -TeamId 1 -Name 'new team name' -Body @{ key = 'value' }

        Invokes PATCH /teams/{team_id}

    .EXAMPLE
        Set-GitHubTeamLegacy -TeamId 1 -Body @{ name = 'new team name' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/update-legacy
        Category: teams / teams
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#update-a-team-legacy
        https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamLegacy.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetTeamLegacy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$TeamId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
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

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        Write-Warning 'The PATCH /teams/{team_id} endpoint is deprecated by GitHub'

        $PathMap = @{ TeamId = 'team_id' }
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
            Path        = '/teams/{team_id}'
            OperationId = 'teams/update-legacy'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a team (Legacy)')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
