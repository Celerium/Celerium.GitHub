function Get-GitHubActivityReposStarredByAuthenticatedUser {
<#
    .SYNOPSIS
        List repositories starred by the authenticated user

    .DESCRIPTION
        The Get-GitHubActivityReposStarredByAuthenticatedUser cmdlet invokes the GET method of the /user/starred endpoint (List repositories starred by the authenticated user)

        Lists repositories the authenticated user has starred.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.star+json': Includes a timestamp of when the star was created.

        Endpoint: GET /user/starred
        API version: 2026-03-10

    .PARAMETER Sort
        The property to sort the results by. 'created' means when the repository was starred. 'updated' means when the repository was last pushed to.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated'

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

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
        Get-GitHubActivityReposStarredByAuthenticatedUser

        Invokes GET /user/starred

    .EXAMPLE
        Get-GitHubActivityReposStarredByAuthenticatedUser -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/list-repos-starred-by-authenticated-user
        Category: activity / starring
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#list-repositories-starred-by-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityReposStarredByAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActivityReposStarredByAuthenticatedUser')]
    param (
        [ValidateSet('created', 'updated')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ Sort = 'sort'; Direction = 'direction'; PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/starred'
            OperationId = 'activity/list-repos-starred-by-authenticated-user'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
