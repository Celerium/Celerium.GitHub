function Set-GitHubTeamAddOrUpdateRepoPermissionsInOrg {
<#
    .SYNOPSIS
        Add or update team repository permissions

    .DESCRIPTION
        The Set-GitHubTeamAddOrUpdateRepoPermissionsInOrg cmdlet invokes the PUT method of the /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo} endpoint (Add or update team repository permissions)

        To add a repository to a team or update the team's permission on a repository, the authenticated user must have admin access to the repository, and must be able to see the team. The repository must be owned by the organization, or a direct fork of a repository owned by the organization. You will get a '422 Unprocessable Entity' status if you attempt to add a repository to a team that is not owned by the organization. Note that, if you choose not to pass any parameters, you'll need to set 'Content-Length' to zero when calling out to this endpoint. For more information, see "HTTP method (https://docs.github.com/rest/guides/getting-started-with-the-rest-api#http-method)."
        [!NOTE]
        You can also specify a team by 'org_id' and 'team_id' using the route 'PUT /organizations/{org_id}/team/{team_id}/repos/{owner}/{repo}'.

        For more information about the permission levels, see "Repository permission levels for an organization (https://docs.github.com/github/setting-up-and-managing-organizations-and-teams/repository-permission-levels-for-an-organization#permission-levels-for-repositories-owned-by-an-organization)".

        Endpoint: PUT /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER TeamSlug
        The slug of the team name.

        Path parameter [ team_slug ]

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Permission
        The permission to grant the team on this repository. We accept the following permissions to be set: 'pull', 'triage', 'moderate', 'push', 'maintain', 'admin' and you can also specify a custom repository role name, if the owning organization has defined any. If no permission is specified, the team's 'permission' attribute will be used to determine what permission to grant the team on this repository.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubTeamAddOrUpdateRepoPermissionsInOrg -Org 'github' -TeamSlug 'justice-league' -Owner 'octocat' -Repo 'Hello-World'

        Invokes PUT /orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}

    .EXAMPLE
        Set-GitHubTeamAddOrUpdateRepoPermissionsInOrg -Org 'github' -TeamSlug 'justice-league' -Owner 'octocat' -Repo 'Hello-World' -Body @{ permission = 'push' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/add-or-update-repo-permissions-in-org
        Category: teams / teams

    .LINK
        https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#add-or-update-team-repository-permissions
        https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamAddOrUpdateRepoPermissionsInOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetTeamAddOrUpdateRepoPermissionsInOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TeamSlug,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Permission,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug'; Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Permission = 'permission' }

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
            Path        = '/orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}'
            OperationId = 'teams/add-or-update-repo-permissions-in-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Add or update team repository permissions')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
