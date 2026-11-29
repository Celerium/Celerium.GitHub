function Get-GitHubRepositoryOrgRuleSuite {
<#
    .SYNOPSIS
        Get an organization rule suite

    .DESCRIPTION
        The Get-GitHubRepositoryOrgRuleSuite cmdlet invokes the GET method of the /orgs/{org}/rulesets/rule-suites/{rule_suite_id} endpoint (Get an organization rule suite)

        Gets information about a suite of rule evaluations from within an organization.
        For more information, see "Managing rulesets for repositories in your organization (https://docs.github.com/organizations/managing-organization-settings/managing-rulesets-for-repositories-in-your-organization#viewing-insights-for-rulesets)."

        Endpoint: GET /orgs/{org}/rulesets/rule-suites/{rule_suite_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RuleSuiteId
        The unique identifier of the rule suite result.
        To get this ID, you can use GET /repos/{owner}/{repo}/rulesets/rule-suites (https://docs.github.com/rest/repos/rule-suites#list-repository-rule-suites)
        for repositories and GET /orgs/{org}/rulesets/rule-suites (https://docs.github.com/rest/orgs/rule-suites#list-organization-rule-suites)
        for organizations.

        Path parameter [ rule_suite_id ]

    .PARAMETER IncludeMetadata
        When set to 'true', the response will include additional metadata for pull request and required status check rule evaluation.
        Results are capped at 50 entries.

        Query parameter [ include_metadata ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryOrgRuleSuite -Org 'github' -RuleSuiteId 1

        Invokes GET /orgs/{org}/rulesets/rule-suites/{rule_suite_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-org-rule-suite
        Category: orgs / rule-suites

    .LINK
        https://docs.github.com/rest/orgs/rule-suites?apiVersion=2026-03-10#get-an-organization-rule-suite
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubRepositoryOrgRuleSuite.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryOrgRuleSuite')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RuleSuiteId,

        [switch]$IncludeMetadata,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RuleSuiteId = 'rule_suite_id' }
        $QueryMap = @{ IncludeMetadata = 'include_metadata' }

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
            Path        = '/orgs/{org}/rulesets/rule-suites/{rule_suite_id}'
            OperationId = 'repos/get-org-rule-suite'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
