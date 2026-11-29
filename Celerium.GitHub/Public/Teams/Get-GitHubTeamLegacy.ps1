function Get-GitHubTeamLegacy {
<#
    .SYNOPSIS
        Get a team (Legacy)

    .DESCRIPTION
        The Get-GitHubTeamLegacy cmdlet invokes the GET method of the /teams/{team_id} endpoint (Get a team (Legacy))

        [!WARNING]
        Endpoint closing down notice: This endpoint route is closing down and will be removed from the Teams API. We recommend migrating your existing code to use the Get a team by name (https://docs.github.com/rest/teams/teams#get-a-team-by-name) endpoint.

        Endpoint: GET /teams/{team_id}
        API version: 2026-03-10

    .PARAMETER TeamId
        The unique identifier of the team.

        Path parameter [ team_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubTeamLegacy -TeamId 1

        Invokes GET /teams/{team_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/get-legacy
        Category: teams / teams
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#get-a-team-legacy
        https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamLegacy.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHTeamLegacy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$TeamId,

        [string]$Accept
    )

    process {

        Write-Warning 'The GET /teams/{team_id} endpoint is deprecated by GitHub'

        $PathMap = @{ TeamId = 'team_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/teams/{team_id}'
            OperationId = 'teams/get-legacy'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
