function Get-GitHubSearchUsers {
<#
    .SYNOPSIS
        Search users

    .DESCRIPTION
        The Get-GitHubSearchUsers cmdlet invokes the GET method of the /search/users endpoint (Search users)

        Find users via various criteria. This method returns up to 100 results per page (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api).

        When searching for users, you can get text match metadata for the issue login, public email, and name fields when you pass the 'text-match' media type. For more details about highlighting search results, see Text match metadata (https://docs.github.com/rest/search/search#text-match-metadata). For more details about how to receive highlighted search results, see Text match metadata (https://docs.github.com/rest/search/search#text-match-metadata).

        For example, if you're looking for a list of popular users, you might try this query:

        'q=tom+repos:%3E42+followers:%3E1000'

        This query searches for users with the name 'tom'. The results are restricted to users with more than 42 repositories and over 1,000 followers.

        This endpoint does not accept authentication and will only include publicly visible users. As an alternative, you can use the GraphQL API. The GraphQL API requires authentication and will return private users, including Enterprise Managed Users (EMUs), that you are authorized to view. For more information, see "GraphQL Queries (https://docs.github.com/graphql/reference/queries#search)."

        Endpoint: GET /search/users
        API version: 2026-03-10

    .PARAMETER Q
        The query contains one or more search keywords and qualifiers. Qualifiers allow you to limit your search to specific areas of GitHub. The REST API supports the same qualifiers as the web interface for GitHub. To learn more about the format of the query, see Constructing a search query (https://docs.github.com/rest/search/search#constructing-a-search-query). See "Searching users (https://docs.github.com/search-github/searching-on-github/searching-users)" for a detailed list of qualifiers.

        Query parameter [ q ]

    .PARAMETER Sort
        Sorts the results of your query by number of 'followers' or 'repositories', or when the person 'joined' GitHub. Default: best match (https://docs.github.com/rest/search/search#ranking-search-results)

        Query parameter [ sort ]

        Allowed values:
        'followers', 'repositories', 'joined'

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

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSearchUsers -Q '<q>'

        Invokes GET /search/users

    .EXAMPLE
        Get-GitHubSearchUsers -Q '<q>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: search/users
        Category: search / search

    .LINK
        https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-users
        https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchUsers.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSearchUsers')]
    param (
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Q,

        [ValidateSet('followers', 'repositories', 'joined')]
        [string]$Sort,

        [ValidateSet('desc', 'asc')]
        [string]$Order,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ Q = 'q'; Sort = 'sort'; Order = 'order'; PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/search/users'
            OperationId = 'search/users'
            PaginationProperty = 'items'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
