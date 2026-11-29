function Get-GitHubApiInsightSummaryStatsByActor {
<#
    .SYNOPSIS
        Get summary stats by actor

    .DESCRIPTION
        The Get-GitHubApiInsightSummaryStatsByActor cmdlet invokes the GET method of the /orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id} endpoint (Get summary stats by actor)

        Get overall statistics of API requests within the organization made by a specific actor. Actors can be GitHub App installations, OAuth apps or other tokens on behalf of a user.

        Under normal conditions, you can expect API data to appear within 4-6 hours after making a request. During incidents or periods of unusually high volume, it may take longer to show up.

        Endpoint: GET /orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER ActorType
        The type of the actor

        Path parameter [ actor_type ]

        Allowed values:
        'installation', 'classic_pat', 'fine_grained_pat', 'oauth_app', 'github_app_user_to_server'

    .PARAMETER ActorId
        The ID of the actor

        Path parameter [ actor_id ]

    .PARAMETER MinTimestamp
        The minimum timestamp to query for stats. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ min_timestamp ]

    .PARAMETER MaxTimestamp
        The maximum timestamp to query for stats. Defaults to the time 30 days ago. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ max_timestamp ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubApiInsightSummaryStatsByActor -Org 'github' -ActorType 'installation' -ActorId 1 -MinTimestamp '<min_timestamp>'

        Invokes GET /orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: api-insights/get-summary-stats-by-actor
        Category: orgs / api-insights

    .LINK
        https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-summary-stats-by-actor
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubApiInsightSummaryStatsByActor.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHApiInsightSummaryStatsByActor')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateSet('installation', 'classic_pat', 'fine_grained_pat', 'oauth_app', 'github_app_user_to_server')]
        [string]$ActorType,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ActorId,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$MinTimestamp,

        [string]$MaxTimestamp,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ActorType = 'actor_type'; ActorId = 'actor_id' }
        $QueryMap = @{ MinTimestamp = 'min_timestamp'; MaxTimestamp = 'max_timestamp' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/insights/api/summary-stats/{actor_type}/{actor_id}'
            OperationId = 'api-insights/get-summary-stats-by-actor'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
