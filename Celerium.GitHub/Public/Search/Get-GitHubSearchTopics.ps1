function Get-GitHubSearchTopics {
<#
    .SYNOPSIS
        Search topics

    .DESCRIPTION
        The Get-GitHubSearchTopics cmdlet invokes the GET method of the /search/topics endpoint (Search topics)

        Find topics via various criteria. Results are sorted by best match. This method returns up to 100 results per page (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api). See "Searching topics (https://docs.github.com/articles/searching-topics/)" for a detailed list of qualifiers.

        When searching for topics, you can get text match metadata for the topic's short\_description, description, name, or display\_name field when you pass the 'text-match' media type. For more details about how to receive highlighted search results, see Text match metadata (https://docs.github.com/rest/search/search#text-match-metadata).

        For example, if you want to search for topics related to Ruby that are featured on https://github.com/topics. Your query might look like this:

        'q=ruby+is:featured'

        This query searches for topics with the keyword 'ruby' and limits the results to find only topics that are featured. The topics that are the best match for the query appear first in the search results.

        Endpoint: GET /search/topics
        API version: 2026-03-10

    .PARAMETER Q
        The query contains one or more search keywords and qualifiers. Qualifiers allow you to limit your search to specific areas of GitHub. The REST API supports the same qualifiers as the web interface for GitHub. To learn more about the format of the query, see Constructing a search query (https://docs.github.com/rest/search/search#constructing-a-search-query).

        Query parameter [ q ]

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
        Get-GitHubSearchTopics -Q '<q>'

        Invokes GET /search/topics

    .EXAMPLE
        Get-GitHubSearchTopics -Q '<q>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: search/topics
        Category: search / search

    .LINK
        https://docs.github.com/rest/search/search?apiVersion=2026-03-10#search-topics
        https://celerium.github.io/Celerium.GitHub/site/Search/Get-GitHubSearchTopics.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSearchTopics')]
    param (
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Q,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ Q = 'q'; PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/search/topics'
            OperationId = 'search/topics'
            PaginationProperty = 'items'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
