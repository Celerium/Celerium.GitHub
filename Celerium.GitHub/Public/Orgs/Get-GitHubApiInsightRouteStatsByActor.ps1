function Get-GitHubApiInsightRouteStatsByActor {
<#
    .SYNOPSIS
        Get route stats by actor

    .DESCRIPTION
        The Get-GitHubApiInsightRouteStatsByActor cmdlet invokes the GET method of the /orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id} endpoint (Get route stats by actor)

        Get API request count statistics for an actor broken down by route within a specified time frame.

        Under normal conditions, you can expect API data to appear within 4-6 hours after making a request. During incidents or periods of unusually high volume, it may take longer to show up.

        Endpoint: GET /orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id}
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

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER Sort
        The property to sort the results by.

        Query parameter [ sort ]

        Allowed values:
        'last_rate_limited_timestamp', 'last_request_timestamp', 'rate_limited_request_count', 'http_method', 'api_route', 'total_request_count'

    .PARAMETER ApiRouteSubstring
        Providing a substring will filter results where the API route contains the substring. This is a case-insensitive search.

        Query parameter [ api_route_substring ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubApiInsightRouteStatsByActor -Org 'github' -ActorType 'installation' -ActorId 1 -MinTimestamp '<min_timestamp>'

        Invokes GET /orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id}

    .EXAMPLE
        Get-GitHubApiInsightRouteStatsByActor -Org 'github' -ActorType 'installation' -ActorId 1 -MinTimestamp '<min_timestamp>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: api-insights/get-route-stats-by-actor
        Category: orgs / api-insights

    .LINK
        https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-route-stats-by-actor
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubApiInsightRouteStatsByActor.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHApiInsightRouteStatsByActor')]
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

        [long]$Page,

        [long]$PerPage,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [ValidateSet('last_rate_limited_timestamp', 'last_request_timestamp', 'rate_limited_request_count', 'http_method', 'api_route', 'total_request_count')]
        [string[]]$Sort,

        [string]$ApiRouteSubstring,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ActorType = 'actor_type'; ActorId = 'actor_id' }
        $QueryMap = @{ MinTimestamp = 'min_timestamp'; MaxTimestamp = 'max_timestamp'; Page = 'page'; PerPage = 'per_page'; Direction = 'direction'; Sort = 'sort'; ApiRouteSubstring = 'api_route_substring' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/insights/api/route-stats/{actor_type}/{actor_id}'
            OperationId = 'api-insights/get-route-stats-by-actor'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
