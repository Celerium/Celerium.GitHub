function Get-GitHubCopilotEnterpriseUserTeamsOneDayReport {
<#
    .SYNOPSIS
        Get Copilot enterprise user-teams report for a specific day

    .DESCRIPTION
        The Get-GitHubCopilotEnterpriseUserTeamsOneDayReport cmdlet invokes the GET method of the /enterprises/{enterprise}/copilot/metrics/reports/user-teams-1-day endpoint (Get Copilot enterprise user-teams report for a specific day)

        Use this endpoint to retrieve download links for the Copilot enterprise user-teams report for a specific day. The report provides user-team join data for Copilot across the enterprise, with one entry per user-team pair.

        The report contains user-team membership data for the specified day, enabling consumers to join with the existing enterprise user reports to compute team-level usage metrics. Reports are generated daily and made available for download through signed URLs with a limited expiration time.

        The response includes download links to the report files, along with the specific date of the report. The report covers a complete day for which data has been processed.

        Enterprise owners, billing managers, and authorized users with fine-grained "View Enterprise Copilot Metrics" permission can retrieve Copilot metrics reports for the enterprise. OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'read:enterprise' scopes to use this endpoint.

        Endpoint: GET /enterprises/{enterprise}/copilot/metrics/reports/user-teams-1-day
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
        Get-GitHubCopilotEnterpriseUserTeamsOneDayReport -Enterprise '<enterprise>' -Day '2025-10-13'

        Invokes GET /enterprises/{enterprise}/copilot/metrics/reports/user-teams-1-day

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/copilot-enterprise-user-teams-one-day-report
        Category: copilot / copilot-usage-metrics

    .LINK
        https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-enterprise-user-teams-report-for-a-specific-day
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotEnterpriseUserTeamsOneDayReport.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotEnterpriseUserTeamsOneDayReport')]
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
            Path        = '/enterprises/{enterprise}/copilot/metrics/reports/user-teams-1-day'
            OperationId = 'copilot/copilot-enterprise-user-teams-one-day-report'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
