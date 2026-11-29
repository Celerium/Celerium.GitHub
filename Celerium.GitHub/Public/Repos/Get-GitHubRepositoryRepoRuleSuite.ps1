function Get-GitHubRepositoryRepoRuleSuite {
<#
    .SYNOPSIS
        Get a repository rule suite

    .DESCRIPTION
        The Get-GitHubRepositoryRepoRuleSuite cmdlet invokes the GET method of the /repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id} endpoint (Get a repository rule suite)

        Gets information about a suite of rule evaluations from within a repository.
        For more information, see "Managing rulesets for a repository (https://docs.github.com/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/managing-rulesets-for-a-repository#viewing-insights-for-rulesets)."

        Endpoint: GET /repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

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
        Get-GitHubRepositoryRepoRuleSuite -Owner 'octocat' -Repo 'Hello-World' -RuleSuiteId 1

        Invokes GET /repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-repo-rule-suite
        Category: repos / rule-suites

    .LINK
        https://docs.github.com/rest/repos/rule-suites?apiVersion=2026-03-10#get-a-repository-rule-suite
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryRepoRuleSuite.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryRepoRuleSuite')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RuleSuiteId,

        [switch]$IncludeMetadata,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RuleSuiteId = 'rule_suite_id' }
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
            Path        = '/repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}'
            OperationId = 'repos/get-repo-rule-suite'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
