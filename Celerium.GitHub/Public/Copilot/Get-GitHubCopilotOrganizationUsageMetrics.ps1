function Get-GitHubCopilotOrganizationUsageMetrics {
<#
    .SYNOPSIS
        Get Copilot organization usage metrics

    .DESCRIPTION
        The Get-GitHubCopilotOrganizationUsageMetrics cmdlet invokes the GET method of the /orgs/{org}/copilot/metrics/reports/organization-28-day/latest endpoint (Get Copilot organization usage metrics)

        Use this endpoint to retrieve download links for the latest 28-day organization Copilot usage metrics report. The report provides comprehensive usage data for Copilot features across the organization.

        The report contains aggregated metrics for the previous 28 days, including usage statistics for various Copilot features, user engagement data, and feature adoption metrics. Reports are generated daily and made available for download through signed URLs with a limited expiration time.

        The response includes download links to the report files, along with the specific date range covered by the report. The report covers a complete 28-day period ending on the most recent day for which data has been processed.

        Organization owners and authorized users with fine-grained "View Organization Copilot Metrics" permission can retrieve Copilot metrics reports for the organization. OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        For more information about organization metrics attribution, see How are metrics attributed across organizations (https://docs.github.com/copilot/concepts/copilot-metrics#how-are-metrics-attributed-across-organizations).

        Endpoint: GET /orgs/{org}/copilot/metrics/reports/organization-28-day/latest
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotOrganizationUsageMetrics -Org 'github'

        Invokes GET /orgs/{org}/copilot/metrics/reports/organization-28-day/latest

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/copilot-organization-usage-metrics
        Category: copilot / copilot-usage-metrics

    .LINK
        https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-usage-metrics
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationUsageMetrics.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotOrganizationUsageMetrics')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/copilot/metrics/reports/organization-28-day/latest'
            OperationId = 'copilot/copilot-organization-usage-metrics'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
