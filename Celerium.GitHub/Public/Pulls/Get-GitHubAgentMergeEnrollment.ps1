function Get-GitHubAgentMergeEnrollment {
<#
    .SYNOPSIS
        Get Agent Merge configuration for a pull request

    .DESCRIPTION
        The Get-GitHubAgentMergeEnrollment cmdlet invokes the GET method of the /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge endpoint (Get Agent Merge configuration for a pull request)

        Gets the Agent Merge configuration for a pull request.

        You must have write access to the repository.

        OAuth app tokens and personal access tokens (classic) need the repo scope for private or internal repositories, or the public_repo scope for public repositories.

        Endpoint: GET /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER PullNumber
        The number that identifies the pull request.

        Path parameter [ pull_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentMergeEnrollment -Owner 'octocat' -Repo 'Hello-World' -PullNumber 42

        Invokes GET /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-merge/get-agent-merge-enrollment
        Category: pulls / agent-merge

    .LINK
        https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#get-agent-merge-configuration-for-a-pull-request
        https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubAgentMergeEnrollment.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentMergeEnrollment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$PullNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PullNumber = 'pull_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge'
            OperationId = 'agent-merge/get-agent-merge-enrollment'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
