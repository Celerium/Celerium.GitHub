function Get-GitHubAppInstallationRequestsForAuthenticatedApp {
<#
    .SYNOPSIS
        List installation requests for the authenticated app

    .DESCRIPTION
        The Get-GitHubAppInstallationRequestsForAuthenticatedApp cmdlet invokes the GET method of the /app/installation-requests endpoint (List installation requests for the authenticated app)

        Lists all the pending installation requests for the authenticated GitHub App.

        Endpoint: GET /app/installation-requests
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
        Get-GitHubAppInstallationRequestsForAuthenticatedApp

        Invokes GET /app/installation-requests

    .EXAMPLE
        Get-GitHubAppInstallationRequestsForAuthenticatedApp -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/list-installation-requests-for-authenticated-app
        Category: apps / apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#list-installation-requests-for-the-authenticated-app
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppInstallationRequestsForAuthenticatedApp.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppInstallationRequestsForAuthenticatedApp')]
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
            Path        = '/app/installation-requests'
            OperationId = 'apps/list-installation-requests-for-authenticated-app'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
