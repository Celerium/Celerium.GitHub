function Remove-GitHubRepositoryRepoRuleset {
<#
    .SYNOPSIS
        Delete a repository ruleset

    .DESCRIPTION
        The Remove-GitHubRepositoryRepoRuleset cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/rulesets/{ruleset_id} endpoint (Delete a repository ruleset)

        Delete a ruleset for a repository.

        Endpoint: DELETE /repos/{owner}/{repo}/rulesets/{ruleset_id}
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubRepositoryRepoRuleset -Owner 'octocat' -Repo 'Hello-World' -RulesetId 1

        Invokes DELETE /repos/{owner}/{repo}/rulesets/{ruleset_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/delete-repo-ruleset
        Category: repos / rules

    .LINK
        https://docs.github.com/rest/repos/rules?apiVersion=2026-03-10#delete-a-repository-ruleset
        https://celerium.github.io/Celerium.GitHub/site/Repos/Remove-GitHubRepositoryRepoRuleset.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveRepositoryRepoRuleset')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RulesetId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RulesetId = 'ruleset_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/rulesets/{ruleset_id}'
            OperationId = 'repos/delete-repo-ruleset'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a repository ruleset')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
