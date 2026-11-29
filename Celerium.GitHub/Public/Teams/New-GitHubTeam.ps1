function New-GitHubTeam {
<#
    .SYNOPSIS
        Create a team

    .DESCRIPTION
        The New-GitHubTeam cmdlet invokes the POST method of the /orgs/{org}/teams endpoint (Create a team)

        To create a team, the authenticated user must be a member or owner of '{org}'. By default, organization members can create teams. Organization owners can limit team creation to organization owners. For more information, see "Setting team creation permissions (https://docs.github.com/articles/setting-team-creation-permissions-in-your-organization)."

        When you create a new team, you automatically become a team maintainer without explicitly adding yourself to the optional array of 'maintainers'. For more information, see "About teams (https://docs.github.com/github/setting-up-and-managing-organizations-and-teams/about-teams)".

        Endpoint: POST /orgs/{org}/teams
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the team.

        Required unless -Body is used

    .PARAMETER Description
        The description of the team.

    .PARAMETER Maintainers
        List GitHub usernames for organization members who will become team maintainers.

    .PARAMETER RepoNames
        The full name (e.g., "organization-name/repository-name") of repositories to add the team to.

        Body property [ repo_names ]

    .PARAMETER Privacy
        The level of privacy this team should have. The options are:
        For a non-nested team:
        - 'secret' - only visible to organization owners and members of this team.
        - 'closed' - visible to all members of this organization.
        Default: 'secret'
        For a parent or child team:
        - 'closed' - visible to all members of this organization.
        Default for child team: 'closed'

        Allowed values:
        'secret', 'closed'

    .PARAMETER NotificationSetting
        The notification setting the team has chosen. The options are:
        - 'notifications_enabled' - team members receive notifications when the team is @mentioned.
        - 'notifications_disabled' - no one receives notifications.
        Default: 'notifications_enabled'

        Body property [ notification_setting ]

        Allowed values:
        'notifications_enabled', 'notifications_disabled'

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
        New-GitHubTeam -Org 'github' -Name 'Justice League' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/teams

    .EXAMPLE
        New-GitHubTeam -Org 'github' -Body @{ name = 'Justice League' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/create
        Category: teams / teams

    .LINK
        https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#create-a-team
        https://celerium.github.io/Celerium.GitHub/site/Teams/New-GitHubTeam.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewTeam')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Description,

        [string[]]$Maintainers,

        [string[]]$RepoNames,

        [ValidateSet('secret', 'closed')]
        [string]$Privacy,

        [ValidateSet('notifications_enabled', 'notifications_disabled')]
        [string]$NotificationSetting,

        [long]$ParentTeamId,

        [string]$ParentTeamSlug,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Name = 'name'; Description = 'description'; Maintainers = 'maintainers'; RepoNames = 'repo_names'; Privacy = 'privacy'; NotificationSetting = 'notification_setting'; ParentTeamId = 'parent_team_id'; ParentTeamSlug = 'parent_team_slug' }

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
            Method      = 'POST'
            Path        = '/orgs/{org}/teams'
            OperationId = 'teams/create'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a team')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
