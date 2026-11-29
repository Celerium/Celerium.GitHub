function Get-GitHubCopilotEnterpriseUsageMetrics {
<#
    .SYNOPSIS
        Get Copilot enterprise usage metrics

    .DESCRIPTION
        The Get-GitHubCopilotEnterpriseUsageMetrics cmdlet invokes the GET method of the /enterprises/{enterprise}/copilot/metrics/reports/enterprise-28-day/latest endpoint (Get Copilot enterprise usage metrics)

        Use this endpoint to retrieve download links for the latest 28-day enterprise Copilot usage metrics report. The report provides comprehensive usage data for Copilot features across the enterprise.

        The report contains aggregated metrics for the previous 28 days, including usage statistics for various Copilot features, user engagement data, and feature adoption metrics. Reports are generated daily and made available for download through signed URLs with a limited expiration time.

        The response includes download links to the report files, along with the specific date range covered by the report. The report covers a complete 28-day period ending on the most recent day for which data has been processed.

        Enterprise owners, billing managers, and authorized users with fine-grained "View Enterprise Copilot Metrics" permission can retrieve Copilot metrics reports for the enterprise. OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'read:enterprise' scopes to use this endpoint.

        Endpoint: GET /enterprises/{enterprise}/copilot/metrics/reports/enterprise-28-day/latest
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotEnterpriseUsageMetrics -Enterprise '<enterprise>'

        Invokes GET /enterprises/{enterprise}/copilot/metrics/reports/enterprise-28-day/latest

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/copilot-enterprise-usage-metrics
        Category: copilot / copilot-usage-metrics

    .LINK
        https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-usage-metrics
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotEnterpriseUsageMetrics.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotEnterpriseUsageMetrics')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/enterprises/{enterprise}/copilot/metrics/reports/enterprise-28-day/latest'
            OperationId = 'copilot/copilot-enterprise-usage-metrics'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
