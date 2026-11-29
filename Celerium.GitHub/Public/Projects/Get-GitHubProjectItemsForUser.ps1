function Get-GitHubProjectItemsForUser {
<#
    .SYNOPSIS
        List items for a user owned project

    .DESCRIPTION
        The Get-GitHubProjectItemsForUser cmdlet invokes the GET method of the /users/{username}/projectsV2/{project_number}/items endpoint (List items for a user owned project)

        List all items for a specific user-owned project accessible by the authenticated user.

        Endpoint: GET /users/{username}/projectsV2/{project_number}/items
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER ProjectNumber
        The project's number.

        Path parameter [ project_number ]

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results before this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results after this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ after ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Q
        Search query to filter items, see Filtering projects (https://docs.github.com/issues/planning-and-tracking-with-projects/customizing-views-in-your-project/filtering-projects) for more information.

        Query parameter [ q ]

    .PARAMETER Fields
        Limit results to specific fields, by their IDs. If not specified, the title field will be returned.

        Example: 'fields[]=123&fields[]=456&fields[]=789' or 'fields=123,456,789'

        Query parameter [ fields ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubProjectItemsForUser -Username 'octocat' -ProjectNumber 1

        Invokes GET /users/{username}/projectsV2/{project_number}/items

    .EXAMPLE
        Get-GitHubProjectItemsForUser -Username 'octocat' -ProjectNumber 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/list-items-for-user
        Category: projects / items

    .LINK
        https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#list-items-for-a-user-owned-project
        https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectItemsForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHProjectItemsForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [string]$Before,

        [string]$After,

        [long]$PerPage,

        [string]$Q,

        [object]$Fields,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; ProjectNumber = 'project_number' }
        $QueryMap = @{ Before = 'before'; After = 'after'; PerPage = 'per_page'; Q = 'q'; Fields = 'fields' }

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
            Path        = '/users/{username}/projectsV2/{project_number}/items'
            OperationId = 'projects/list-items-for-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
