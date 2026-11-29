function Get-GitHubRepositoryRepoRulesets {
<#
    .SYNOPSIS
        Get all repository rulesets

    .DESCRIPTION
        The Get-GitHubRepositoryRepoRulesets cmdlet invokes the GET method of the /repos/{owner}/{repo}/rulesets endpoint (Get all repository rulesets)

        Get all the rulesets for a repository.

        Endpoint: GET /repos/{owner}/{repo}/rulesets
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER IncludesParents
        Include rulesets configured at higher levels that apply to this repository

        Query parameter [ includes_parents ]

    .PARAMETER Targets
        A comma-separated list of rule targets to filter by.
        If provided, only rulesets that apply to the specified targets will be returned.
        For example, 'branch,tag,push'.

        Query parameter [ targets ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryRepoRulesets -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/rulesets

    .EXAMPLE
        Get-GitHubRepositoryRepoRulesets -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-repo-rulesets
        Category: repos / rules

    .LINK
        https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-all-repository-rulesets
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryRepoRulesets.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryRepoRulesets')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [long]$PerPage,

        [long]$Page,

        [switch]$IncludesParents,

        [string]$Targets,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page'; IncludesParents = 'includes_parents'; Targets = 'targets' }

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
            Path        = '/repos/{owner}/{repo}/rulesets'
            OperationId = 'repos/get-repo-rulesets'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
