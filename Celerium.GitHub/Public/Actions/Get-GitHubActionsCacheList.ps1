function Get-GitHubActionsCacheList {
<#
    .SYNOPSIS
        List GitHub Actions caches for a repository

    .DESCRIPTION
        The Get-GitHubActionsCacheList cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/caches endpoint (List GitHub Actions caches for a repository)

        Lists the GitHub Actions caches for a repository.

        OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/actions/caches
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER Ref
        The full Git reference for narrowing down the cache. The 'ref' for a branch should be formatted as 'refs/heads/<branch name>'. To reference a pull request use 'refs/pull/<number>/merge'.

        Query parameter [ ref ]

    .PARAMETER Key
        An explicit key or prefix for identifying the cache

        Query parameter [ key ]

    .PARAMETER Sort
        The property to sort the results by. 'created_at' means when the cache was created. 'last_accessed_at' means when the cache was last accessed. 'size_in_bytes' is the size of the cache in bytes.

        Query parameter [ sort ]

        Default value: last_accessed_at

        Allowed values:
        'created_at', 'last_accessed_at', 'size_in_bytes'

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsCacheList -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/actions/caches

    .EXAMPLE
        Get-GitHubActionsCacheList -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-actions-cache-list
        Category: actions / cache

    .LINK
        https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#list-github-actions-caches-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCacheList.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsCacheList')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [long]$PerPage,

        [long]$Page,

        [string]$Ref,

        [string]$Key,

        [ValidateSet('created_at', 'last_accessed_at', 'size_in_bytes')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page'; Ref = 'ref'; Key = 'key'; Sort = 'sort'; Direction = 'direction' }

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
            Path        = '/repos/{owner}/{repo}/actions/caches'
            OperationId = 'actions/get-actions-cache-list'
            PathParameters = $PathValues
            PaginationProperty = 'actions_caches'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
