function Get-GitHubIssueList {
<#
    .SYNOPSIS
        List issues assigned to the authenticated user

    .DESCRIPTION
        The Get-GitHubIssueList cmdlet invokes the GET method of the /issues endpoint (List issues assigned to the authenticated user)

        List issues assigned to the authenticated user across all visible repositories including owned repositories, member
        repositories, and organization repositories. You can use the 'filter' query parameter to fetch issues that are not
        necessarily assigned to you.
        [!NOTE]
        GitHub's REST API considers every pull request an issue, but not every issue is a pull request. For this reason, "Issues" endpoints may return both issues and pull requests in the response. You can identify pull requests by the 'pull_request' key. Be aware that the 'id' of a pull request returned from "Issues" endpoints will be an _issue id_. To find out the pull request id, use the "List pull requests (https://docs.github.com/rest/pulls/pulls#list-pull-requests)" endpoint.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw markdown body. Response will include 'body'. This is the default if you do not pass any specific media type.
        - 'application/vnd.github.text+json': Returns a text only representation of the markdown body. Response will include 'body_text'.
        - 'application/vnd.github.html+json': Returns HTML rendered from the body's markdown. Response will include 'body_html'.
        - 'application/vnd.github.full+json': Returns raw, text, and HTML representations. Response will include 'body', 'body_text', and 'body_html'.

        Endpoint: GET /issues
        API version: 2026-03-10

    .PARAMETER Filter
        Indicates which sorts of issues to return. 'assigned' means issues assigned to you. 'created' means issues created by you. 'mentioned' means issues mentioning you. 'subscribed' means issues you're subscribed to updates for. 'all' or 'repos' means all issues you can see, regardless of participation or creation.

        Query parameter [ filter ]

        Default value: assigned

        Allowed values:
        'assigned', 'created', 'mentioned', 'subscribed', 'repos', 'all'

    .PARAMETER State
        Indicates the state of the issues to return.

        Query parameter [ state ]

        Default value: open

        Allowed values:
        'open', 'closed', 'all'

    .PARAMETER Labels
        A list of comma separated label names. Example: 'bug,ui,@high'

        Query parameter [ labels ]

    .PARAMETER Sort
        What to sort results by.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated', 'comments'

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER Since
        Only show results that were last updated after the given time. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ since ]

    .PARAMETER Collab
        The collab value of the request

        Query parameter [ collab ]

    .PARAMETER Orgs
        The orgs value of the request

        Query parameter [ orgs ]

    .PARAMETER Owned
        The owned value of the request

        Query parameter [ owned ]

    .PARAMETER Pulls
        The pulls value of the request

        Query parameter [ pulls ]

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
        Get-GitHubIssueList

        Invokes GET /issues

    .EXAMPLE
        Get-GitHubIssueList -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/list
        Category: issues / issues
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#list-issues-assigned-to-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueList.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHIssueList')]
    param (
        [ValidateSet('assigned', 'created', 'mentioned', 'subscribed', 'repos', 'all')]
        [string]$Filter,

        [ValidateSet('open', 'closed', 'all')]
        [string]$State,

        [string]$Labels,

        [ValidateSet('created', 'updated', 'comments')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [datetime]$Since,

        [switch]$Collab,

        [switch]$Orgs,

        [switch]$Owned,

        [switch]$Pulls,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ Filter = 'filter'; State = 'state'; Labels = 'labels'; Sort = 'sort'; Direction = 'direction'; Since = 'since'; Collab = 'collab'; Orgs = 'orgs'; Owned = 'owned'; Pulls = 'pulls'; PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/issues'
            OperationId = 'issues/list'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
