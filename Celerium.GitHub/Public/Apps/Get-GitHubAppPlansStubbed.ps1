function Get-GitHubAppPlansStubbed {
<#
    .SYNOPSIS
        List plans (stubbed)

    .DESCRIPTION
        The Get-GitHubAppPlansStubbed cmdlet invokes the GET method of the /marketplace_listing/stubbed/plans endpoint (List plans (stubbed))

        Lists all plans that are part of your GitHub Marketplace listing.

        GitHub Apps must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint. OAuth apps must use basic authentication (https://docs.github.com/rest/authentication/authenticating-to-the-rest-api#using-basic-authentication) with their client ID and client secret to access this endpoint.

        Endpoint: GET /marketplace_listing/stubbed/plans
        API version: 2026-03-10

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
        Get-GitHubAppPlansStubbed

        Invokes GET /marketplace_listing/stubbed/plans

    .EXAMPLE
        Get-GitHubAppPlansStubbed -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/list-plans-stubbed
        Category: apps / marketplace
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-plans-stubbed
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppPlansStubbed.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppPlansStubbed')]
    param (
        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/marketplace_listing/stubbed/plans'
            OperationId = 'apps/list-plans-stubbed'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
