function Get-GitHubBillingGithubBillingUsageSummaryReportOrg {
<#
    .SYNOPSIS
        Get billing usage summary for an organization

    .DESCRIPTION
        The Get-GitHubBillingGithubBillingUsageSummaryReportOrg cmdlet invokes the GET method of the /organizations/{org}/settings/billing/usage/summary endpoint (Get billing usage summary for an organization)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Gets a summary report of usage for an organization. To use this endpoint, you must be an administrator of an organization within an enterprise or an organization account.

        Note: Only data from the past 24 months is accessible via this endpoint.

        Endpoint: GET /organizations/{org}/settings/billing/usage/summary
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Year
        If specified, only return results for a single year. The value of 'year' is an integer with four digits representing a year. For example, '2025'. Default value is the current year.

        Query parameter [ year ]

    .PARAMETER Month
        If specified, only return results for a single month. The value of 'month' is an integer between '1' and '12'. Default value is the current month. If no year is specified the default 'year' is used.

        Query parameter [ month ]

    .PARAMETER Day
        If specified, only return results for a single day. The value of 'day' is an integer between '1' and '31'. If no 'year' or 'month' is specified, the default 'year' and 'month' are used.

        Query parameter [ day ]

    .PARAMETER Repository
        The repository name to query for usage in the format owner/repository.

        Query parameter [ repository ]

    .PARAMETER Product
        The product name to query usage for. The name is not case sensitive.

        Query parameter [ product ]

    .PARAMETER Sku
        The SKU to query for usage.

        Query parameter [ sku ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubBillingGithubBillingUsageSummaryReportOrg -Org 'github'

        Invokes GET /organizations/{org}/settings/billing/usage/summary

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: billing/get-github-billing-usage-summary-report-org
        Category: billing / usage

    .LINK
        https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-summary-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingGithubBillingUsageSummaryReportOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHBillingGithubBillingUsageSummaryReportOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$Year,

        [long]$Month,

        [long]$Day,

        [string]$Repository,

        [string]$Product,

        [string]$Sku,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Year = 'year'; Month = 'month'; Day = 'day'; Repository = 'repository'; Product = 'product'; Sku = 'sku' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/organizations/{org}/settings/billing/usage/summary'
            OperationId = 'billing/get-github-billing-usage-summary-report-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
