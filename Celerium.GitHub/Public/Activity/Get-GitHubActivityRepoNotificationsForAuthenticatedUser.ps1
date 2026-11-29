function Get-GitHubActivityRepoNotificationsForAuthenticatedUser {
<#
    .SYNOPSIS
        List repository notifications for the authenticated user

    .DESCRIPTION
        The Get-GitHubActivityRepoNotificationsForAuthenticatedUser cmdlet invokes the GET method of the /repos/{owner}/{repo}/notifications endpoint (List repository notifications for the authenticated user)

        Lists all notifications for the current user in the specified repository.

        Endpoint: GET /repos/{owner}/{repo}/notifications
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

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
        Get-GitHubActivityRepoNotificationsForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/notifications

    .EXAMPLE
        Get-GitHubActivityRepoNotificationsForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/list-repo-notifications-for-authenticated-user
        Category: activity / notifications
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#list-repository-notifications-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityRepoNotificationsForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActivityRepoNotificationsForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [switch]$All,

        [switch]$IsDone,

        [switch]$Participating,

        [datetime]$Since,

        [datetime]$Before,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ All = 'all'; IsDone = 'is_done'; Participating = 'participating'; Since = 'since'; Before = 'before'; PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/repos/{owner}/{repo}/notifications'
            OperationId = 'activity/list-repo-notifications-for-authenticated-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
