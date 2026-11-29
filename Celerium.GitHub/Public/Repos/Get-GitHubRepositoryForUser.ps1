function Get-GitHubRepositoryForUser {
<#
    .SYNOPSIS
        List repositories for a user

    .DESCRIPTION
        The Get-GitHubRepositoryForUser cmdlet invokes the GET method of the /users/{username}/repos endpoint (List repositories for a user)

        Lists public repositories for the specified user.

        Endpoint: GET /users/{username}/repos
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Type
        Limit results to repositories of the specified type.

        Query parameter [ type ]

        Default value: owner

        Allowed values:
        'all', 'owner', 'member'

    .PARAMETER Sort
        The property to sort the results by.

        Query parameter [ sort ]

        Default value: full_name

        Allowed values:
        'created', 'updated', 'pushed', 'full_name'

    .PARAMETER Direction
        The order to sort by. Default: 'asc' when using 'full_name', otherwise 'desc'.

        Query parameter [ direction ]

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
        Get-GitHubRepositoryForUser -Username 'octocat'

        Invokes GET /users/{username}/repos

    .EXAMPLE
        Get-GitHubRepositoryForUser -Username 'octocat' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-for-user
        Category: repos / repos

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repositories-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [ValidateSet('all', 'owner', 'member')]
        [string]$Type,

        [ValidateSet('created', 'updated', 'pushed', 'full_name')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username' }
        $QueryMap = @{ Type = 'type'; Sort = 'sort'; Direction = 'direction'; PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/users/{username}/repos'
            OperationId = 'repos/list-for-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
