function Get-GitHubCopilotOrganizationReposOneDayReport {
<#
    .SYNOPSIS
        Get Copilot organization repository report for a specific day

    .DESCRIPTION
        The Get-GitHubCopilotOrganizationReposOneDayReport cmdlet invokes the GET method of the /orgs/{org}/copilot/metrics/reports/repos-1-day endpoint (Get Copilot organization repository report for a specific day)

        Use this endpoint to retrieve download links for the Copilot organization repository report for a specific day. The report provides per-repository pull request metrics for Copilot across the organization, with one entry per repository.

        The report contains repository-level pull request activity for the specified day, including the Copilot Coding Agent (CCA) and Copilot Code Review (CCR) breakdowns. Only repositories that had activity on the specified day are included. Reports are generated daily and made available for download through signed URLs with a limited expiration time.

        The response includes download links to the report files, along with the specific date of the report. The report covers a complete day for which data has been processed.

        Organization owners and authorized users with fine-grained "View Organization Copilot Metrics" permission can retrieve Copilot metrics reports for the organization. OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        For more information about organization metrics attribution, see How are metrics attributed across organizations (https://docs.github.com/copilot/concepts/copilot-metrics#how-are-metrics-attributed-across-organizations).

        Endpoint: GET /orgs/{org}/copilot/metrics/reports/repos-1-day
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Day
        The day to request data for, in 'YYYY-MM-DD' format.

        Query parameter [ day ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotOrganizationReposOneDayReport -Org 'github' -Day '2025-10-13'

        Invokes GET /orgs/{org}/copilot/metrics/reports/repos-1-day

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/copilot-organization-repos-one-day-report
        Category: copilot / copilot-usage-metrics

    .LINK
        https://docs.github.com/rest/copilot/copilot-usage-metrics?apiVersion=2026-03-10#get-copilot-organization-repository-report-for-a-specific-day
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationReposOneDayReport.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotOrganizationReposOneDayReport')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Day,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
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
            Path        = '/orgs/{org}/copilot/metrics/reports/repos-1-day'
            OperationId = 'copilot/copilot-organization-repos-one-day-report'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
