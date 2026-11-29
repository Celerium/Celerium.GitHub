function Get-GitHubRepositoryBranchesForHeadCommit {
<#
    .SYNOPSIS
        List branches for HEAD commit

    .DESCRIPTION
        The Get-GitHubRepositoryBranchesForHeadCommit cmdlet invokes the GET method of the /repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head endpoint (List branches for HEAD commit)

        Protected branches are available in public repositories with GitHub Free and GitHub Free for organizations, and in public and private repositories with GitHub Pro, GitHub Team, GitHub Enterprise Cloud, and GitHub Enterprise Server. For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

        Returns all branches where the given commit SHA is the HEAD, or latest commit for the branch.

        Endpoint: GET /repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER CommitSha
        The SHA of the commit.

        Path parameter [ commit_sha ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryBranchesForHeadCommit -Owner 'octocat' -Repo 'Hello-World' -CommitSha '<commit_sha>'

        Invokes GET /repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-branches-for-head-commit
        Category: commits / commits

    .LINK
        https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-branches-for-head-commit
        https://celerium.github.io/Celerium.GitHub/site/Commits/Get-GitHubRepositoryBranchesForHeadCommit.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryBranchesForHeadCommit')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$CommitSha,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CommitSha = 'commit_sha' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head'
            OperationId = 'repos/list-branches-for-head-commit'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
