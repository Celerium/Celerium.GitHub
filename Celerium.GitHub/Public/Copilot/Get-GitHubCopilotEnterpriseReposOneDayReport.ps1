function Get-GitHubCopilotEnterpriseReposOneDayReport {
<#
    .SYNOPSIS
        Get Copilot enterprise repository report for a specific day

    .DESCRIPTION
        The Get-GitHubCopilotEnterpriseReposOneDayReport cmdlet invokes the GET method of the /enterprises/{enterprise}/copilot/metrics/reports/repos-1-day endpoint (Get Copilot enterprise repository report for a specific day)

        Use this endpoint to retrieve download links for the Copilot enterprise repository report for a specific day. The report provides per-repository pull request metrics for Copilot across the enterprise, with one entry per repository.

        The report contains repository-level pull request activity for the specified day, including the Copilot Coding Agent (CCA) and Copilot Code Review (CCR) breakdowns. Only repositories that had activity on the specified day are included. Reports are generated daily and made available for download through signed URLs with a limited expiration time.

        The response includes download links to the report files, along with the specific date of the report. The report covers a complete day for which data has been processed.

        Enterprise owners, billing managers, and authorized users with fine-grained "View Enterprise Copilot Metrics" permission can retrieve Copilot metrics reports for the enterprise. OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'read:enterprise' scopes to use this endpoint.

        Endpoint: GET /enterprises/{enterprise}/copilot/metrics/reports/repos-1-day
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
        Get-GitHubCopilotEnterpriseReposOneDayReport -Enterprise '<enterprise>' -Day '2025-10-13'

        Invokes GET /enterprises/{enterprise}/copilot/metrics/reports/repos-1-day

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/copilot-enterprise-repos-one-day-report
        Category: copilot / copilot-usage-metrics

    .LINK
        https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-repository-report-for-a-specific-day
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotEnterpriseReposOneDayReport.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotEnterpriseReposOneDayReport')]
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
            Path        = '/enterprises/{enterprise}/copilot/metrics/reports/repos-1-day'
            OperationId = 'copilot/copilot-enterprise-repos-one-day-report'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
