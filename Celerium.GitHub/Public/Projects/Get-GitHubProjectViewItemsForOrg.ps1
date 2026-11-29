function Get-GitHubProjectViewItemsForOrg {
<#
    .SYNOPSIS
        List items for an organization project view

    .DESCRIPTION
        The Get-GitHubProjectViewItemsForOrg cmdlet invokes the GET method of the /orgs/{org}/projectsV2/{project_number}/views/{view_number}/items endpoint (List items for an organization project view)

        List items in an organization project with the saved view's filter applied.

        Endpoint: GET /orgs/{org}/projectsV2/{project_number}/views/{view_number}/items
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER ProjectNumber
        The project's number.

        Path parameter [ project_number ]

    .PARAMETER ViewNumber
        The number that identifies the project view.

        Path parameter [ view_number ]

    .PARAMETER Fields
        Limit results to specific fields, by their IDs. If not specified, the
        title field will be returned.

        Example: 'fields[]=123&fields[]=456&fields[]=789' or 'fields=123,456,789'

        Query parameter [ fields ]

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

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubProjectViewItemsForOrg -Org 'github' -ProjectNumber 1 -ViewNumber 1

        Invokes GET /orgs/{org}/projectsV2/{project_number}/views/{view_number}/items

    .EXAMPLE
        Get-GitHubProjectViewItemsForOrg -Org 'github' -ProjectNumber 1 -ViewNumber 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/list-view-items-for-org
        Category: projects / items

    .LINK
        https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#list-items-for-an-organization-project-view
        https://celerium.github.io/Celerium.GitHub/site/Projects/Get-GitHubProjectViewItemsForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHProjectViewItemsForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ViewNumber,

        [object]$Fields,

        [string]$Before,

        [string]$After,

        [long]$PerPage,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ProjectNumber = 'project_number'; ViewNumber = 'view_number' }
        $QueryMap = @{ Fields = 'fields'; Before = 'before'; After = 'after'; PerPage = 'per_page' }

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
            Path        = '/orgs/{org}/projectsV2/{project_number}/views/{view_number}/items'
            OperationId = 'projects/list-view-items-for-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
