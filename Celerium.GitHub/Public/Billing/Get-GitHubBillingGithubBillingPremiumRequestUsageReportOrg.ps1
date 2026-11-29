function Get-GitHubBillingGithubBillingPremiumRequestUsageReportOrg {
<#
    .SYNOPSIS
        Get billing premium request usage report for an organization

    .DESCRIPTION
        The Get-GitHubBillingGithubBillingPremiumRequestUsageReportOrg cmdlet invokes the GET method of the /organizations/{org}/settings/billing/premium_request/usage endpoint (Get billing premium request usage report for an organization)

        Gets a report of premium request usage for an organization. To use this endpoint, you must be an administrator of an organization within an enterprise or an organization account.

        Note: Only data from the past 24 months is accessible via this endpoint.

        Endpoint: GET /organizations/{org}/settings/billing/premium_request/usage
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

    .PARAMETER User
        The user name to query usage for. The name is not case sensitive.

        Query parameter [ user ]

    .PARAMETER Model
        The model name to query usage for. The name is not case sensitive.

        Query parameter [ model ]

    .PARAMETER Product
        The product name to query usage for. The name is not case sensitive.

        Query parameter [ product ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubBillingGithubBillingPremiumRequestUsageReportOrg -Org 'github'

        Invokes GET /organizations/{org}/settings/billing/premium_request/usage

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: billing/get-github-billing-premium-request-usage-report-org
        Category: billing / usage

    .LINK
        https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-premium-request-usage-report-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingGithubBillingPremiumRequestUsageReportOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHBillingGithubBillingPremiumRequestUsageReportOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$Year,

        [long]$Month,

        [long]$Day,

        [string]$User,

        [string]$Model,

        [string]$Product,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Year = 'year'; Month = 'month'; Day = 'day'; User = 'user'; Model = 'model'; Product = 'product' }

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
            Path        = '/organizations/{org}/settings/billing/premium_request/usage'
            OperationId = 'billing/get-github-billing-premium-request-usage-report-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
