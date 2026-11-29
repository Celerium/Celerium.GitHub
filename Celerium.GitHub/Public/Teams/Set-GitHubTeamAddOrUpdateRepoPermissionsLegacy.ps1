function Set-GitHubTeamAddOrUpdateRepoPermissionsLegacy {
<#
    .SYNOPSIS
        Add or update team repository permissions (Legacy)

    .DESCRIPTION
        The Set-GitHubTeamAddOrUpdateRepoPermissionsLegacy cmdlet invokes the PUT method of the /teams/{team_id}/repos/{owner}/{repo} endpoint (Add or update team repository permissions (Legacy))

        [!WARNING]
        Endpoint closing down notice: This endpoint route is closing down and will be removed from the Teams API. We recommend migrating your existing code to use the new "Add or update team repository permissions (https://docs.github.com/rest/teams/teams#add-or-update-team-repository-permissions)" endpoint.

        To add a repository to a team or update the team's permission on a repository, the authenticated user must have admin access to the repository, and must be able to see the team. The repository must be owned by the organization, or a direct fork of a repository owned by the organization. You will get a '422 Unprocessable Entity' status if you attempt to add a repository to a team that is not owned by the organization.

        Note that, if you choose not to pass any parameters, you'll need to set 'Content-Length' to zero when calling out to this endpoint. For more information, see "HTTP method (https://docs.github.com/rest/guides/getting-started-with-the-rest-api#http-method)."

        Endpoint: PUT /teams/{team_id}/repos/{owner}/{repo}
        API version: 2026-03-10

    .PARAMETER TeamId
        The unique identifier of the team.

        Path parameter [ team_id ]

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Permission
        The permission to grant the team on this repository. If no permission is specified, the team's 'permission' attribute will be used to determine what permission to grant the team on this repository.

        Allowed values:
        'pull', 'moderate', 'push', 'admin'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubTeamAddOrUpdateRepoPermissionsLegacy -TeamId 1 -Owner 'octocat' -Repo 'Hello-World'

        Invokes PUT /teams/{team_id}/repos/{owner}/{repo}

    .EXAMPLE
        Set-GitHubTeamAddOrUpdateRepoPermissionsLegacy -TeamId 1 -Owner 'octocat' -Repo 'Hello-World' -Body @{ permission = 'pull' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/add-or-update-repo-permissions-legacy
        Category: teams / teams
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#add-or-update-team-repository-permissions-legacy
        https://celerium.github.io/Celerium.GitHub/site/Teams/Set-GitHubTeamAddOrUpdateRepoPermissionsLegacy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetTeamAddOrUpdateRepoPermissionsLegacy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$TeamId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [ValidateSet('pull', 'moderate', 'push', 'admin')]
        [string]$Permission,

        [object]$Body,

        [string]$Accept
    )

    process {

        Write-Warning 'The PUT /teams/{team_id}/repos/{owner}/{repo} endpoint is deprecated by GitHub'

        $PathMap = @{ TeamId = 'team_id'; Owner = 'owner'; Repo = 'repo' }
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
            Path        = '/teams/{team_id}/repos/{owner}/{repo}'
            OperationId = 'teams/add-or-update-repo-permissions-legacy'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Add or update team repository permissions (Legacy)')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
