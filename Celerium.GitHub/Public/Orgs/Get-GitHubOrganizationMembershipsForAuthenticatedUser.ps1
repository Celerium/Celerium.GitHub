function Get-GitHubOrganizationMembershipsForAuthenticatedUser {
<#
    .SYNOPSIS
        List organization memberships for the authenticated user

    .DESCRIPTION
        The Get-GitHubOrganizationMembershipsForAuthenticatedUser cmdlet invokes the GET method of the /user/memberships/orgs endpoint (List organization memberships for the authenticated user)

        Lists all of the authenticated user's organization memberships.

        Endpoint: GET /user/memberships/orgs
        API version: 2026-03-10

    .PARAMETER State
        Indicates the state of the memberships to return. If not specified, the API returns both active and pending memberships.

        Query parameter [ state ]

        Allowed values:
        'active', 'pending'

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
        Get-GitHubOrganizationMembershipsForAuthenticatedUser

        Invokes GET /user/memberships/orgs

    .EXAMPLE
        Get-GitHubOrganizationMembershipsForAuthenticatedUser -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-memberships-for-authenticated-user
        Category: orgs / members

    .LINK
        https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-organization-memberships-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationMembershipsForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationMembershipsForAuthenticatedUser')]
    param (
        [ValidateSet('active', 'pending')]
        [string]$State,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ State = 'state'; PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/memberships/orgs'
            OperationId = 'orgs/list-memberships-for-authenticated-user'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
