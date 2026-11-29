function Get-GitHubBillingGithubBillingUsageSummaryReportUser {
<#
    .SYNOPSIS
        Get billing usage summary for a user

    .DESCRIPTION
        The Get-GitHubBillingGithubBillingUsageSummaryReportUser cmdlet invokes the GET method of the /users/{username}/settings/billing/usage/summary endpoint (Get billing usage summary for a user)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Gets a summary report of usage for a user.

        Note: Only data from the past 24 months is accessible via this endpoint.

        Endpoint: GET /users/{username}/settings/billing/usage/summary
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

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
        Get-GitHubBillingGithubBillingUsageSummaryReportUser -Username 'octocat'

        Invokes GET /users/{username}/settings/billing/usage/summary

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: billing/get-github-billing-usage-summary-report-user
        Category: billing / usage

    .LINK
        https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-summary-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingGithubBillingUsageSummaryReportUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHBillingGithubBillingUsageSummaryReportUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [long]$Year,

        [long]$Month,

        [long]$Day,

        [string]$Repository,

        [string]$Product,

        [string]$Sku,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username' }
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
            Path        = '/users/{username}/settings/billing/usage/summary'
            OperationId = 'billing/get-github-billing-usage-summary-report-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
