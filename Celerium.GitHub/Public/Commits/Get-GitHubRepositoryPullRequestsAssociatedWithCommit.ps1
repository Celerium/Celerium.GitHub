function Get-GitHubRepositoryPullRequestsAssociatedWithCommit {
<#
    .SYNOPSIS
        List pull requests associated with a commit

    .DESCRIPTION
        The Get-GitHubRepositoryPullRequestsAssociatedWithCommit cmdlet invokes the GET method of the /repos/{owner}/{repo}/commits/{commit_sha}/pulls endpoint (List pull requests associated with a commit)

        Lists the merged pull request that introduced the commit to the repository. If the commit is not present in the default branch, it will return merged and open pull requests associated with the commit.

        To list the open or merged pull requests associated with a branch, you can set the 'commit_sha' parameter to the branch name.

        Endpoint: GET /repos/{owner}/{repo}/commits/{commit_sha}/pulls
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
        Get-GitHubRepositoryPullRequestsAssociatedWithCommit -Owner 'octocat' -Repo 'Hello-World' -CommitSha '<commit_sha>'

        Invokes GET /repos/{owner}/{repo}/commits/{commit_sha}/pulls

    .EXAMPLE
        Get-GitHubRepositoryPullRequestsAssociatedWithCommit -Owner 'octocat' -Repo 'Hello-World' -CommitSha '<commit_sha>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-pull-requests-associated-with-commit
        Category: commits / commits

    .LINK
        https://docs.github.com/rest/commits/commits?apiVersion=2026-03-10#list-pull-requests-associated-with-a-commit
        https://celerium.github.io/Celerium.GitHub/site/Commits/Get-GitHubRepositoryPullRequestsAssociatedWithCommit.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryPullRequestsAssociatedWithCommit')]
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

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CommitSha = 'commit_sha' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/repos/{owner}/{repo}/commits/{commit_sha}/pulls'
            OperationId = 'repos/list-pull-requests-associated-with-commit'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
