function Get-GitHubBillingGithubBillingUsageReportOrg {
<#
    .SYNOPSIS
        Get billing usage report for an organization

    .DESCRIPTION
        The Get-GitHubBillingGithubBillingUsageReportOrg cmdlet invokes the GET method of the /organizations/{org}/settings/billing/usage endpoint (Get billing usage report for an organization)

        Gets a report of the total usage for an organization. To use this endpoint, you must be an administrator of an organization within an enterprise or an organization account.

        Note: This endpoint is only available to organizations with access to the enhanced billing platform. For more information, see "About the enhanced billing platform (https://docs.github.com/billing/using-the-new-billing-platform)."

        Endpoint: GET /organizations/{org}/settings/billing/usage
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Year
        If specified, only return results for a single year. The value of 'year' is an integer with four digits representing a year. For example, '2025'. Default value is the current year.

        Query parameter [ year ]

    .PARAMETER Month
        If specified, only return results for a single month. The value of 'month' is an integer between '1' and '12'. If no year is specified the default 'year' is used.

        Query parameter [ month ]

    .PARAMETER Day
        If specified, only return results for a single day. The value of 'day' is an integer between '1' and '31'. If no 'year' or 'month' is specified, the default 'year' and 'month' are used.

        Query parameter [ day ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubBillingGithubBillingUsageReportOrg -Org 'github'

        Invokes GET /organizations/{org}/settings/billing/usage

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: billing/get-github-billing-usage-report-org
        Category: billing / usage

    .LINK
        https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-report-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingGithubBillingUsageReportOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHBillingGithubBillingUsageReportOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$Year,

        [long]$Month,

        [long]$Day,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Year = 'year'; Month = 'month'; Day = 'day' }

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
            Path        = '/organizations/{org}/settings/billing/usage'
            OperationId = 'billing/get-github-billing-usage-report-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
