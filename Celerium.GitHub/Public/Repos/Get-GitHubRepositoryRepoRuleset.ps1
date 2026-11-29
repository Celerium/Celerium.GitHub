function Get-GitHubRepositoryRepoRuleset {
<#
    .SYNOPSIS
        Get a repository ruleset

    .DESCRIPTION
        The Get-GitHubRepositoryRepoRuleset cmdlet invokes the GET method of the /repos/{owner}/{repo}/rulesets/{ruleset_id} endpoint (Get a repository ruleset)

        Get a ruleset for a repository.

        Note: To prevent leaking sensitive information, the 'bypass_actors' property is only returned if the user
        making the API request has write access to the ruleset.

        Endpoint: GET /repos/{owner}/{repo}/rulesets/{ruleset_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER RulesetId
        The ID of the ruleset.

        Path parameter [ ruleset_id ]

    .PARAMETER IncludesParents
        Include rulesets configured at higher levels that apply to this repository

        Query parameter [ includes_parents ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryRepoRuleset -Owner 'octocat' -Repo 'Hello-World' -RulesetId 1

        Invokes GET /repos/{owner}/{repo}/rulesets/{ruleset_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-repo-ruleset
        Category: repos / rules

    .LINK
        https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-a-repository-ruleset
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryRepoRuleset.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryRepoRuleset')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RulesetId,

        [switch]$IncludesParents,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RulesetId = 'ruleset_id' }
        $QueryMap = @{ IncludesParents = 'includes_parents' }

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
            Path        = '/repos/{owner}/{repo}/rulesets/{ruleset_id}'
            OperationId = 'repos/get-repo-ruleset'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
