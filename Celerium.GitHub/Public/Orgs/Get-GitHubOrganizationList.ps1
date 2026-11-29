function Get-GitHubOrganizationList {
<#
    .SYNOPSIS
        List organizations

    .DESCRIPTION
        The Get-GitHubOrganizationList cmdlet invokes the GET method of the /organizations endpoint (List organizations)

        Lists all organizations, in the order that they were created.
        [!NOTE]
        Pagination is powered exclusively by the 'since' parameter. Use the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers) to get the URL for the next page of organizations.

        Endpoint: GET /organizations
        API version: 2026-03-10

    .PARAMETER Since
        An organization ID. Only return organizations with an ID greater than this ID.

        Query parameter [ since ]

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
        Get-GitHubOrganizationList

        Invokes GET /organizations

    .EXAMPLE
        Get-GitHubOrganizationList -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list
        Category: orgs / orgs

    .LINK
        https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-organizations
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationList.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationList')]
    param (
        [long]$Since,

        [long]$PerPage,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ Since = 'since'; PerPage = 'per_page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/organizations'
            OperationId = 'orgs/list'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
