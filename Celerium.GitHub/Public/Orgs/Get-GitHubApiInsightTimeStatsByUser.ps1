function Get-GitHubApiInsightTimeStatsByUser {
<#
    .SYNOPSIS
        Get time stats by user

    .DESCRIPTION
        The Get-GitHubApiInsightTimeStatsByUser cmdlet invokes the GET method of the /orgs/{org}/insights/api/time-stats/users/{user_id} endpoint (Get time stats by user)

        Get the number of API requests and rate-limited requests made within an organization by a specific user over a specified time period.

        Under normal conditions, you can expect API data to appear within 4-6 hours after making a request. During incidents or periods of unusually high volume, it may take longer to show up.

        Endpoint: GET /orgs/{org}/insights/api/time-stats/users/{user_id}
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

    .PARAMETER TimestampIncrement
        The increment of time used to breakdown the query results (5m, 10m, 1h, etc.)

        Query parameter [ timestamp_increment ]

    .PARAMETER MaxTimestamp
        The maximum timestamp to query for stats. Defaults to the time 30 days ago. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ max_timestamp ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubApiInsightTimeStatsByUser -Org 'github' -UserId '<user_id>' -MinTimestamp '<min_timestamp>' -TimestampIncrement '<timestamp_increment>'

        Invokes GET /orgs/{org}/insights/api/time-stats/users/{user_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: api-insights/get-time-stats-by-user
        Category: orgs / api-insights

    .LINK
        https://docs.github.com/rest/orgs/api-insights?apiVersion=2026-03-10#get-time-stats-by-user
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubApiInsightTimeStatsByUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHApiInsightTimeStatsByUser')]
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

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$TimestampIncrement,

        [string]$MaxTimestamp,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; UserId = 'user_id' }
        $QueryMap = @{ MinTimestamp = 'min_timestamp'; TimestampIncrement = 'timestamp_increment'; MaxTimestamp = 'max_timestamp' }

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
            Path        = '/orgs/{org}/insights/api/time-stats/users/{user_id}'
            OperationId = 'api-insights/get-time-stats-by-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
