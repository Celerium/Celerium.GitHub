function Get-GitHubInteractionPullRequestBypassListForRepo {
<#
    .SYNOPSIS
        Get pull request creation cap bypass list for a repository

    .DESCRIPTION
        The Get-GitHubInteractionPullRequestBypassListForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list endpoint (Get pull request creation cap bypass list for a repository)

        Lists the users that are on the pull request creation cap bypass list for a
        repository. Users on this list can create pull requests regardless of any
        configured pull request creation cap.

        Only users with maintainer permissions can view the bypass list.

        Endpoint: GET /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubInteractionPullRequestBypassListForRepo -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/get-pull-request-bypass-list-for-repo
        Category: interactions / repos

    .LINK
        https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-pull-request-creation-cap-bypass-list-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestBypassListForRepo.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHInteractionPullRequestBypassListForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/interaction-limits/pulls/bypass-list'
            OperationId = 'interactions/get-pull-request-bypass-list-for-repo'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
