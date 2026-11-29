function Get-GitHubLicenseAllCommonlyUsed {
<#
    .SYNOPSIS
        Get all commonly used licenses

    .DESCRIPTION
        The Get-GitHubLicenseAllCommonlyUsed cmdlet invokes the GET method of the /licenses endpoint (Get all commonly used licenses)

        Lists the most commonly used licenses on GitHub. For more information, see "Licensing a repository (https://docs.github.com/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository)."

        Endpoint: GET /licenses
        API version: 2026-03-10

    .PARAMETER Featured
        The featured value of the request

        Query parameter [ featured ]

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
        Get-GitHubLicenseAllCommonlyUsed

        Invokes GET /licenses

    .EXAMPLE
        Get-GitHubLicenseAllCommonlyUsed -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: licenses/get-all-commonly-used
        Category: licenses / licenses

    .LINK
        https://docs.github.com/rest/licenses/licenses?apiVersion=2026-03-10#get-all-commonly-used-licenses
        https://celerium.github.io/Celerium.GitHub/site/Licenses/Get-GitHubLicenseAllCommonlyUsed.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHLicenseAllCommonlyUsed')]
    param (
        [switch]$Featured,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ Featured = 'featured'; PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/licenses'
            OperationId = 'licenses/get-all-commonly-used'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
