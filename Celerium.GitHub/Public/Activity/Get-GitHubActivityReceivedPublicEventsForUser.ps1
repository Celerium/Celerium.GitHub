function Get-GitHubActivityReceivedPublicEventsForUser {
<#
    .SYNOPSIS
        List public events received by a user

    .DESCRIPTION
        The Get-GitHubActivityReceivedPublicEventsForUser cmdlet invokes the GET method of the /users/{username}/received_events/public endpoint (List public events received by a user)

        [!NOTE]
        This API is not built to serve real-time use cases. Depending on the time of day, event latency can be anywhere from 30s to 6h.

        Endpoint: GET /users/{username}/received_events/public
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActivityReceivedPublicEventsForUser -Username 'octocat'

        Invokes GET /users/{username}/received_events/public

    .EXAMPLE
        Get-GitHubActivityReceivedPublicEventsForUser -Username 'octocat' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/list-received-public-events-for-user
        Category: activity / events

    .LINK
        https://docs.github.com/rest/activity/events?apiVersion=2026-03-10#list-public-events-received-by-a-user
        https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityReceivedPublicEventsForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActivityReceivedPublicEventsForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/users/{username}/received_events/public'
            OperationId = 'activity/list-received-public-events-for-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
