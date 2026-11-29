function Get-GitHubActivityNotificationsForAuthenticatedUser {
<#
    .SYNOPSIS
        List notifications for the authenticated user

    .DESCRIPTION
        The Get-GitHubActivityNotificationsForAuthenticatedUser cmdlet invokes the GET method of the /notifications endpoint (List notifications for the authenticated user)

        List all notifications for the current user, sorted by most recently updated.

        Endpoint: GET /notifications
        API version: 2026-03-10

    .PARAMETER All
        If 'true', show notifications marked as read.

        Query parameter [ all ]

    .PARAMETER IsDone
        Whether to return only done notifications ('true') or exclude them ('false'). When omitted, notifications are not filtered by done status. Use 'all=true&is_done=true' for done notifications or 'all=true&is_done=false' for both read and unread inbox notifications. If 'all' is omitted or 'false', 'is_done=true' returns no notifications.

        Query parameter [ is_done ]

    .PARAMETER Participating
        If 'true', only shows notifications in which the user is directly participating or mentioned.

        Query parameter [ participating ]

    .PARAMETER Since
        Only show results that were last updated after the given time. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ since ]

    .PARAMETER Before
        Only show notifications updated before the given time. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ before ]

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 50). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 50

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActivityNotificationsForAuthenticatedUser

        Invokes GET /notifications

    .EXAMPLE
        Get-GitHubActivityNotificationsForAuthenticatedUser -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/list-notifications-for-authenticated-user
        Category: activity / notifications
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#list-notifications-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityNotificationsForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActivityNotificationsForAuthenticatedUser')]
    param (
        [switch]$All,

        [switch]$IsDone,

        [switch]$Participating,

        [datetime]$Since,

        [datetime]$Before,

        [long]$Page,

        [long]$PerPage,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ All = 'all'; IsDone = 'is_done'; Participating = 'participating'; Since = 'since'; Before = 'before'; Page = 'page'; PerPage = 'per_page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/notifications'
            OperationId = 'activity/list-notifications-for-authenticated-user'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
