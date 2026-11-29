function Get-GitHubRepositoryForAuthenticatedUser {
<#
    .SYNOPSIS
        List repositories for the authenticated user

    .DESCRIPTION
        The Get-GitHubRepositoryForAuthenticatedUser cmdlet invokes the GET method of the /user/repos endpoint (List repositories for the authenticated user)

        Lists repositories that the authenticated user has explicit permission (':read', ':write', or ':admin') to access.

        The authenticated user has explicit permission to access repositories they own, repositories where they are a collaborator, and repositories that they can access through an organization membership.

        Endpoint: GET /user/repos
        API version: 2026-03-10

    .PARAMETER Visibility
        Limit results to repositories with the specified visibility.

        Query parameter [ visibility ]

        Default value: all

        Allowed values:
        'all', 'public', 'private'

    .PARAMETER Affiliation
        Comma-separated list of values. Can include:
        - 'owner': Repositories that are owned by the authenticated user.
        - 'collaborator': Repositories that the user has been added to as a collaborator.
        - 'organization_member': Repositories that the user has access to through being a member of an organization. This includes every repository on every team that the user is on.

        Query parameter [ affiliation ]

        Default value: owner,collaborator,organization_member

    .PARAMETER Type
        Limit results to repositories of the specified type. Will cause a '422' error if used in the same request as visibility or affiliation.

        Query parameter [ type ]

        Default value: all

        Allowed values:
        'all', 'owner', 'public', 'private', 'member'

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

    .PARAMETER Since
        Only show repositories updated after the given time. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ since ]

    .PARAMETER Before
        Only show repositories updated before the given time. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ before ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryForAuthenticatedUser

        Invokes GET /user/repos

    .EXAMPLE
        Get-GitHubRepositoryForAuthenticatedUser -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-for-authenticated-user
        Category: repos / repos
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repositories-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryForAuthenticatedUser')]
    param (
        [ValidateSet('all', 'public', 'private')]
        [string]$Visibility,

        [string]$Affiliation,

        [ValidateSet('all', 'owner', 'public', 'private', 'member')]
        [string]$Type,

        [ValidateSet('created', 'updated', 'pushed', 'full_name')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [long]$PerPage,

        [long]$Page,

        [datetime]$Since,

        [datetime]$Before,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ Visibility = 'visibility'; Affiliation = 'affiliation'; Type = 'type'; Sort = 'sort'; Direction = 'direction'; PerPage = 'per_page'; Page = 'page'; Since = 'since'; Before = 'before' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/repos'
            OperationId = 'repos/list-for-authenticated-user'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
