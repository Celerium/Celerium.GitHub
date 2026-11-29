function Get-GitHubBillingGithubBillingUsageReportUser {
<#
    .SYNOPSIS
        Get billing usage report for a user

    .DESCRIPTION
        The Get-GitHubBillingGithubBillingUsageReportUser cmdlet invokes the GET method of the /users/{username}/settings/billing/usage endpoint (Get billing usage report for a user)

        Gets a report of the total usage for a user.

        Note: This endpoint is only available to users with access to the enhanced billing platform.

        Endpoint: GET /users/{username}/settings/billing/usage
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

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
        Get-GitHubBillingGithubBillingUsageReportUser -Username 'octocat'

        Invokes GET /users/{username}/settings/billing/usage

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: billing/get-github-billing-usage-report-user
        Category: billing / usage

    .LINK
        https://docs.github.com/rest/billing/usage?apiVersion=2026-03-10#get-billing-usage-report-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingGithubBillingUsageReportUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHBillingGithubBillingUsageReportUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [long]$Year,

        [long]$Month,

        [long]$Day,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username' }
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
            Path        = '/users/{username}/settings/billing/usage'
            OperationId = 'billing/get-github-billing-usage-report-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
