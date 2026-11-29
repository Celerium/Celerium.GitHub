function Get-GitHubAppReposAccessibleToInstallation {
<#
    .SYNOPSIS
        List repositories accessible to the app installation

    .DESCRIPTION
        The Get-GitHubAppReposAccessibleToInstallation cmdlet invokes the GET method of the /installation/repositories endpoint (List repositories accessible to the app installation)

        List repositories that an app installation can access.

        Endpoint: GET /installation/repositories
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
        Get-GitHubAppReposAccessibleToInstallation

        Invokes GET /installation/repositories

    .EXAMPLE
        Get-GitHubAppReposAccessibleToInstallation -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/list-repos-accessible-to-installation
        Category: apps / installations

    .LINK
        https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#list-repositories-accessible-to-the-app-installation
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppReposAccessibleToInstallation.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppReposAccessibleToInstallation')]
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
            Path        = '/installation/repositories'
            OperationId = 'apps/list-repos-accessible-to-installation'
            PaginationProperty = 'repositories'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
