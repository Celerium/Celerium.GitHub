function Get-GitHubRepositoryRepoRulesetVersion {
<#
    .SYNOPSIS
        Get repository ruleset version

    .DESCRIPTION
        The Get-GitHubRepositoryRepoRulesetVersion cmdlet invokes the GET method of the /repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id} endpoint (Get repository ruleset version)

        Get a version of a repository ruleset.

        Endpoint: GET /repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id}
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

    .PARAMETER VersionId
        The ID of the version

        Path parameter [ version_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryRepoRulesetVersion -Owner 'octocat' -Repo 'Hello-World' -RulesetId 1 -VersionId 1

        Invokes GET /repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-repo-ruleset-version
        Category: repos / rules

    .LINK
        https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#get-repository-ruleset-version
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryRepoRulesetVersion.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryRepoRulesetVersion')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RulesetId,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$VersionId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RulesetId = 'ruleset_id'; VersionId = 'version_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id}'
            OperationId = 'repos/get-repo-ruleset-version'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
