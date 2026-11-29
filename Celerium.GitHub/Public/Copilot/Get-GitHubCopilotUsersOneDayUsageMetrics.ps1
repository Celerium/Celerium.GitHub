function Get-GitHubCopilotUsersOneDayUsageMetrics {
<#
    .SYNOPSIS
        Get Copilot users usage metrics for a specific day

    .DESCRIPTION
        The Get-GitHubCopilotUsersOneDayUsageMetrics cmdlet invokes the GET method of the /enterprises/{enterprise}/copilot/metrics/reports/users-1-day endpoint (Get Copilot users usage metrics for a specific day)

        Use this endpoint to retrieve download links for the Copilot user usage metrics report for a specific day. The report provides detailed user-level usage data and engagement metrics for Copilot features across the enterprise.

        The report contains user-specific metrics for the specified day, including individual user engagement statistics, feature usage patterns, and adoption metrics broken down by user. This report allows authorized users to analyze Copilot usage at the user level to understand adoption patterns and identify opportunities for increased engagement.

        Reports are generated daily and made available for download through signed URLs with a limited expiration time. The response includes download links to the report files, along with the specific date of the report. The report covers a complete day for which data has been processed. Reports are available starting from October 10, 2025, and historical data can be accessed for up to 1 year from the current date.

        Enterprise owners, billing managers, and authorized users with fine-grained "View Enterprise Copilot Metrics" permission can retrieve Copilot metrics reports for the enterprise. OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'read:enterprise' scopes to use this endpoint.

        Endpoint: GET /enterprises/{enterprise}/copilot/metrics/reports/users-1-day
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER Day
        The day to request data for, in 'YYYY-MM-DD' format.

        Query parameter [ day ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotUsersOneDayUsageMetrics -Enterprise '<enterprise>' -Day '2025-10-13'

        Invokes GET /enterprises/{enterprise}/copilot/metrics/reports/users-1-day

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/copilot-users-one-day-usage-metrics
        Category: copilot / copilot-usage-metrics

    .LINK
        https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-users-usage-metrics-for-a-specific-day
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotUsersOneDayUsageMetrics.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotUsersOneDayUsageMetrics')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Day,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }
        $QueryMap = @{ Day = 'day' }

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
            Path        = '/enterprises/{enterprise}/copilot/metrics/reports/users-1-day'
            OperationId = 'copilot/copilot-users-one-day-usage-metrics'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
