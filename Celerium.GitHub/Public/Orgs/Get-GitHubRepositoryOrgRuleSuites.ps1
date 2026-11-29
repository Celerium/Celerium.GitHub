function Get-GitHubRepositoryOrgRuleSuites {
<#
    .SYNOPSIS
        List organization rule suites

    .DESCRIPTION
        The Get-GitHubRepositoryOrgRuleSuites cmdlet invokes the GET method of the /orgs/{org}/rulesets/rule-suites endpoint (List organization rule suites)

        Lists suites of rule evaluations at the organization level.
        For more information, see "Managing rulesets for repositories in your organization (https://docs.github.com/organizations/managing-organization-settings/managing-rulesets-for-repositories-in-your-organization#viewing-insights-for-rulesets)."

        Endpoint: GET /orgs/{org}/rulesets/rule-suites
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Ref
        The name of the ref. Cannot contain wildcard characters. Optionally prefix with 'refs/heads/' to limit to branches or 'refs/tags/' to limit to tags. Omit the prefix to search across all refs. When specified, only rule evaluations triggered for this ref will be returned.

        Query parameter [ ref ]

    .PARAMETER RepositoryName
        The name of the repository to filter on.

        Query parameter [ repository_name ]

    .PARAMETER TimePeriod
        The time period to filter by.

        For example, 'day' will filter for rule suites that occurred in the past 24 hours, and 'week' will filter for rule suites that occurred in the past 7 days (168 hours).

        Query parameter [ time_period ]

        Default value: day

        Allowed values:
        'hour', 'day', 'week', 'month'

    .PARAMETER ActorName
        The handle for the GitHub user account to filter on. When specified, only rule evaluations triggered by this actor will be returned.

        Query parameter [ actor_name ]

    .PARAMETER RuleSuiteResult
        The rule suite results to filter on. When specified, only suites with this result will be returned.

        Query parameter [ rule_suite_result ]

        Default value: all

        Allowed values:
        'pass', 'fail', 'bypass', 'all'

    .PARAMETER EvaluateStatus
        The evaluate status to filter on. When specified, only rule suites resulting from rulesets with the specified evaluate status will be returned.
        - 'all' - all rule suites will be returned.
        - 'active' - only rule suites resulting from rulesets in active (non-evaluate) mode will be returned.
        - 'evaluate' - only rule suites resulting from rulesets in evaluate mode will be returned.

        Query parameter [ evaluate_status ]

        Default value: all

        Allowed values:
        'all', 'active', 'evaluate'

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryOrgRuleSuites -Org 'github'

        Invokes GET /orgs/{org}/rulesets/rule-suites

    .EXAMPLE
        Get-GitHubRepositoryOrgRuleSuites -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-org-rule-suites
        Category: orgs / rule-suites

    .LINK
        https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#list-organization-rule-suites
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubRepositoryOrgRuleSuites.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryOrgRuleSuites')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Ref,

        [string]$RepositoryName,

        [ValidateSet('hour', 'day', 'week', 'month')]
        [string]$TimePeriod,

        [string]$ActorName,

        [ValidateSet('pass', 'fail', 'bypass', 'all')]
        [string]$RuleSuiteResult,

        [ValidateSet('all', 'active', 'evaluate')]
        [string]$EvaluateStatus,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Ref = 'ref'; RepositoryName = 'repository_name'; TimePeriod = 'time_period'; ActorName = 'actor_name'; RuleSuiteResult = 'rule_suite_result'; EvaluateStatus = 'evaluate_status'; PerPage = 'per_page'; Page = 'page' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/rulesets/rule-suites'
            OperationId = 'repos/get-org-rule-suites'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
