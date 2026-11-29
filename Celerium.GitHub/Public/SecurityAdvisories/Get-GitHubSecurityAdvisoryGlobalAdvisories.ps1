function Get-GitHubSecurityAdvisoryGlobalAdvisories {
<#
    .SYNOPSIS
        List global security advisories

    .DESCRIPTION
        The Get-GitHubSecurityAdvisoryGlobalAdvisories cmdlet invokes the GET method of the /advisories endpoint (List global security advisories)

        Lists all global security advisories that match the specified parameters. If no other parameters are defined, the request will return only GitHub-reviewed advisories that are not malware.

        By default, all responses will exclude advisories for malware, because malware are not standard vulnerabilities. To list advisories for malware, you must include the 'type' parameter in your request, with the value 'malware'. For more information about the different types of security advisories, see "About the GitHub Advisory database (https://docs.github.com/code-security/security-advisories/global-security-advisories/about-the-github-advisory-database#about-types-of-security-advisories)."

        Endpoint: GET /advisories
        API version: 2026-03-10

    .PARAMETER GhsaId
        If specified, only advisories with this GHSA (GitHub Security Advisory) identifier will be returned.

        Query parameter [ ghsa_id ]

    .PARAMETER Type
        If specified, only advisories of this type will be returned. By default, a request with no other parameters defined will only return reviewed advisories that are not malware.

        Query parameter [ type ]

        Default value: reviewed

        Allowed values:
        'reviewed', 'malware', 'unreviewed'

    .PARAMETER CveId
        If specified, only advisories with this CVE (Common Vulnerabilities and Exposures) identifier will be returned.

        Query parameter [ cve_id ]

    .PARAMETER Ecosystem
        If specified, only advisories for these ecosystems will be returned.

        Query parameter [ ecosystem ]

        Allowed values:
        'rubygems', 'npm', 'pip', 'maven', 'nuget', 'composer', 'go', 'rust', 'erlang', 'actions', 'pub', 'other', 'swift'

    .PARAMETER Severity
        If specified, only advisories with these severities will be returned.

        Query parameter [ severity ]

        Allowed values:
        'unknown', 'low', 'medium', 'high', 'critical'

    .PARAMETER Cwes
        If specified, only advisories with these Common Weakness Enumerations (CWEs) will be returned.

        Example: 'cwes=79,284,22' or 'cwes[]=79&cwes[]=284&cwes[]=22'

        Query parameter [ cwes ]

    .PARAMETER IsWithdrawn
        Whether to only return advisories that have been withdrawn.

        Query parameter [ is_withdrawn ]

    .PARAMETER Affects
        If specified, only return advisories that affect any of 'package' or 'package@version'. A maximum of 1000 packages can be specified.
        If the query parameter causes the URL to exceed the maximum URL length supported by your client, you must specify fewer packages.

        Example: 'affects=package1,package2@1.0.0,package3@2.0.0' or 'affects[]=package1&affects[]=package2@1.0.0'

        Query parameter [ affects ]

    .PARAMETER Published
        If specified, only return advisories that were published on a date or date range.

        For more information on the syntax of the date range, see "Understanding the search syntax (https://docs.github.com/search-github/getting-started-with-searching-on-github/understanding-the-search-syntax#query-for-dates)."

        Query parameter [ published ]

    .PARAMETER Updated
        If specified, only return advisories that were updated on a date or date range.

        For more information on the syntax of the date range, see "Understanding the search syntax (https://docs.github.com/search-github/getting-started-with-searching-on-github/understanding-the-search-syntax#query-for-dates)."

        Query parameter [ updated ]

    .PARAMETER Modified
        If specified, only show advisories that were updated or published on a date or date range.

        For more information on the syntax of the date range, see "Understanding the search syntax (https://docs.github.com/search-github/getting-started-with-searching-on-github/understanding-the-search-syntax#query-for-dates)."

        Query parameter [ modified ]

    .PARAMETER EpssPercentage
        If specified, only return advisories that have an EPSS percentage score that matches the provided value.
        The EPSS percentage represents the likelihood of a CVE being exploited.

        Query parameter [ epss_percentage ]

    .PARAMETER EpssPercentile
        If specified, only return advisories that have an EPSS percentile score that matches the provided value.
        The EPSS percentile represents the relative rank of the CVE's likelihood of being exploited compared to other CVEs.

        Query parameter [ epss_percentile ]

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results before this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results after this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ after ]

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Sort
        The property to sort the results by.

        Query parameter [ sort ]

        Default value: published

        Allowed values:
        'updated', 'published', 'epss_percentage', 'epss_percentile'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecurityAdvisoryGlobalAdvisories

        Invokes GET /advisories

    .EXAMPLE
        Get-GitHubSecurityAdvisoryGlobalAdvisories -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/list-global-advisories
        Category: security-advisories / global-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/global-advisories?apiVersion=2026-03-10#list-global-security-advisories
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryGlobalAdvisories.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecurityAdvisoryGlobalAdvisories')]
    param (
        [string]$GhsaId,

        [ValidateSet('reviewed', 'malware', 'unreviewed')]
        [string]$Type,

        [string]$CveId,

        [ValidateSet('rubygems', 'npm', 'pip', 'maven', 'nuget', 'composer', 'go', 'rust', 'erlang', 'actions', 'pub', 'other', 'swift')]
        [string]$Ecosystem,

        [ValidateSet('unknown', 'low', 'medium', 'high', 'critical')]
        [string]$Severity,

        [object]$Cwes,

        [switch]$IsWithdrawn,

        [object]$Affects,

        [string]$Published,

        [string]$Updated,

        [string]$Modified,

        [string]$EpssPercentage,

        [string]$EpssPercentile,

        [string]$Before,

        [string]$After,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [long]$PerPage,

        [ValidateSet('updated', 'published', 'epss_percentage', 'epss_percentile')]
        [string]$Sort,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ GhsaId = 'ghsa_id'; Type = 'type'; CveId = 'cve_id'; Ecosystem = 'ecosystem'; Severity = 'severity'; Cwes = 'cwes'; IsWithdrawn = 'is_withdrawn'; Affects = 'affects'; Published = 'published'; Updated = 'updated'; Modified = 'modified'; EpssPercentage = 'epss_percentage'; EpssPercentile = 'epss_percentile'; Before = 'before'; After = 'after'; Direction = 'direction'; PerPage = 'per_page'; Sort = 'sort' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/advisories'
            OperationId = 'security-advisories/list-global-advisories'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
