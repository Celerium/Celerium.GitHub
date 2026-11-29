function Get-GitHubSearchIssuesAndPullRequests {
<#
    .SYNOPSIS
        Search issues and pull requests

    .DESCRIPTION
        The Get-GitHubSearchIssuesAndPullRequests cmdlet invokes the GET method of the /search/issues endpoint (Search issues and pull requests)

        Find issues by state and keyword. This method returns up to 100 results per page (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api).

        When searching for issues, you can get text match metadata for the issue title, issue body, and issue comment body fields when you pass the 'text-match' media type. For more details about how to receive highlighted
        search results, see Text match metadata (https://docs.github.com/rest/search/search#text-match-metadata).

        For example, if you want to find the oldest unresolved Python bugs on Windows. Your query might look something like this.

        'q=windows+label:bug+language:python+state:open&sort=created&order=asc'

        This query searches for the keyword 'windows', within any open issue that is labeled as 'bug'. The search runs across repositories whose primary language is Python. The results are sorted by creation date in ascending order, which means the oldest issues appear first in the search results.
        [!NOTE]
        For requests made by GitHub Apps with a user access token, you can't retrieve a combination of issues and pull requests in a single query. Requests that don't include the 'is:issue' or 'is:pull-request' qualifier will receive an HTTP '422 Unprocessable Entity' response. To get results for both issues and pull requests, you must send separate queries for issues and pull requests. For more information about the 'is' qualifier, see "Searching only issues or pull requests (https://docs.github.com/github/searching-for-information-on-github/searching-issues-and-pull-requests#search-only-issues-or-pull-requests)."

        Endpoint: GET /search/issues
        API version: 2026-03-10

    .PARAMETER Q
        The query contains one or more search keywords and qualifiers. Qualifiers allow you to limit your search to specific areas of GitHub. The REST API supports the same qualifiers as the web interface for GitHub. To learn more about the format of the query, see Constructing a search query (https://docs.github.com/rest/search/search#constructing-a-search-query). See "Searching issues and pull requests (https://docs.github.com/search-github/searching-on-github/searching-issues-and-pull-requests)" for a detailed list of qualifiers.

        Query parameter [ q ]

    .PARAMETER Sort
        Sorts the results of your query by the number of 'comments', 'reactions', 'reactions-+1', 'reactions--1', 'reactions-smile', 'reactions-thinking_face', 'reactions-heart', 'reactions-tada', or 'interactions'. You can also sort results by how recently the items were 'created' or 'updated', Default: best match (https://docs.github.com/rest/search/search#ranking-search-results)

        Query parameter [ sort ]

        Allowed values:
        'comments', 'reactions', 'reactions-+1', 'reactions--1', 'reactions-smile', 'reactions-thinking_face', 'reactions-heart', 'reactions-tada', 'interactions', 'created', 'updated'

    .PARAMETER Order
        Determines whether the first search result returned is the highest number of matches ('desc') or lowest number of matches ('asc'). This parameter is ignored unless you provide 'sort'.

        Query parameter [ order ]

        Default value: desc

        Allowed values:
        'desc', 'asc'

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AdvancedSearch
        Set to 'true' to use advanced search.
        Example: 'http://api.github.com/search/issues?q={query}&advanced_search=true'

        Query parameter [ advanced_search ]

    .PARAMETER SearchType
        The type of search to perform on issues. When not specified, the default is lexical search.

        - 'semantic' - performs a pure semantic (vector) search using embedding-based understanding.
        - 'hybrid' - combines semantic search with lexical search for best results.

        Semantic and hybrid search require authentication and are rate limited to 10 requests per minute.
        Only applies to issue searches ('/search/issues').

        Query parameter [ search_type ]

        Allowed values:
        'semantic', 'hybrid'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSearchIssuesAndPullRequests -Q '<q>'

        Invokes GET /search/issues

    .EXAMPLE
        Get-GitHubSearchIssuesAndPullRequests -Q '<q>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: search/issues-and-pull-requests
        Category: search / search

    .LINK
        https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-issues-and-pull-requests
        https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchIssuesAndPullRequests.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSearchIssuesAndPullRequests')]
    param (
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Q,

        [ValidateSet('comments', 'reactions', 'reactions-+1', 'reactions--1', 'reactions-smile', 'reactions-thinking_face', 'reactions-heart', 'reactions-tada', 'interactions', 'created', 'updated')]
        [string]$Sort,

        [ValidateSet('desc', 'asc')]
        [string]$Order,

        [long]$PerPage,

        [long]$Page,

        [string]$AdvancedSearch,

        [ValidateSet('semantic', 'hybrid')]
        [string]$SearchType,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ Q = 'q'; Sort = 'sort'; Order = 'order'; PerPage = 'per_page'; Page = 'page'; AdvancedSearch = 'advanced_search'; SearchType = 'search_type' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/search/issues'
            OperationId = 'search/issues-and-pull-requests'
            PaginationProperty = 'items'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
