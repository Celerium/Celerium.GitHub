function Get-GitHubSearchLabels {
<#
    .SYNOPSIS
        Search labels

    .DESCRIPTION
        The Get-GitHubSearchLabels cmdlet invokes the GET method of the /search/labels endpoint (Search labels)

        Find labels in a repository with names or descriptions that match search keywords. Returns up to 100 results per page (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api).

        When searching for labels, you can get text match metadata for the label name and description fields when you pass the 'text-match' media type. For more details about how to receive highlighted search results, see Text match metadata (https://docs.github.com/rest/search/search#text-match-metadata).

        For example, if you want to find labels in the 'linguist' repository that match 'bug', 'defect', or 'enhancement'. Your query might look like this:

        'q=bug+defect+enhancement&repository_id=64778136'

        The labels that best match the query appear first in the search results.

        Endpoint: GET /search/labels
        API version: 2026-03-10

    .PARAMETER RepositoryId
        The id of the repository.

        Query parameter [ repository_id ]

    .PARAMETER Q
        The search keywords. This endpoint does not accept qualifiers in the query. To learn more about the format of the query, see Constructing a search query (https://docs.github.com/rest/search/search#constructing-a-search-query).

        Query parameter [ q ]

    .PARAMETER Sort
        Sorts the results of your query by when the label was 'created' or 'updated'. Default: best match (https://docs.github.com/rest/search/search#ranking-search-results)

        Query parameter [ sort ]

        Allowed values:
        'created', 'updated'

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
        Get-GitHubSearchLabels -RepositoryId 1 -Q '<q>'

        Invokes GET /search/labels

    .EXAMPLE
        Get-GitHubSearchLabels -RepositoryId 1 -Q '<q>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: search/labels
        Category: search / search

    .LINK
        https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-labels
        https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchLabels.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSearchLabels')]
    param (
        [Parameter(Mandatory)]
        [long]$RepositoryId,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Q,

        [ValidateSet('created', 'updated')]
        [string]$Sort,

        [ValidateSet('desc', 'asc')]
        [string]$Order,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ RepositoryId = 'repository_id'; Q = 'q'; Sort = 'sort'; Order = 'order'; PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/search/labels'
            OperationId = 'search/labels'
            PaginationProperty = 'items'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
