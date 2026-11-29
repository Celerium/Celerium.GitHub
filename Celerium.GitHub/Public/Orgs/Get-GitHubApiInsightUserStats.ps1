function Get-GitHubApiInsightUserStats {
<#
    .SYNOPSIS
        Get user stats

    .DESCRIPTION
        The Get-GitHubApiInsightUserStats cmdlet invokes the GET method of the /orgs/{org}/insights/api/user-stats/{user_id} endpoint (Get user stats)

        Get API usage statistics within an organization for a user broken down by the type of access.

        Under normal conditions, you can expect API data to appear within 4-6 hours after making a request. During incidents or periods of unusually high volume, it may take longer to show up.

        Endpoint: GET /orgs/{org}/insights/api/user-stats/{user_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER UserId
        The ID of the user to query for stats

        Path parameter [ user_id ]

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
        'last_rate_limited_timestamp', 'last_request_timestamp', 'rate_limited_request_count', 'subject_name', 'total_request_count'

    .PARAMETER ActorNameSubstring
        Providing a substring will filter results where the actor name contains the substring. This is a case-insensitive search.

        Query parameter [ actor_name_substring ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubApiInsightUserStats -Org 'github' -UserId '<user_id>' -MinTimestamp '<min_timestamp>'

        Invokes GET /orgs/{org}/insights/api/user-stats/{user_id}

    .EXAMPLE
        Get-GitHubApiInsightUserStats -Org 'github' -UserId '<user_id>' -MinTimestamp '<min_timestamp>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: api-insights/get-user-stats
        Category: orgs / api-insights

    .LINK
        https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-user-stats
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubApiInsightUserStats.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHApiInsightUserStats')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$UserId,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$MinTimestamp,

        [string]$MaxTimestamp,

        [long]$Page,

        [long]$PerPage,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [ValidateSet('last_rate_limited_timestamp', 'last_request_timestamp', 'rate_limited_request_count', 'subject_name', 'total_request_count')]
        [string[]]$Sort,

        [string]$ActorNameSubstring,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; UserId = 'user_id' }
        $QueryMap = @{ MinTimestamp = 'min_timestamp'; MaxTimestamp = 'max_timestamp'; Page = 'page'; PerPage = 'per_page'; Direction = 'direction'; Sort = 'sort'; ActorNameSubstring = 'actor_name_substring' }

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
            Path        = '/orgs/{org}/insights/api/user-stats/{user_id}'
            OperationId = 'api-insights/get-user-stats'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
