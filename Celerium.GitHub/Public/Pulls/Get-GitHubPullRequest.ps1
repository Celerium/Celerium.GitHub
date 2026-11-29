function Get-GitHubPullRequest {
<#
    .SYNOPSIS
        Get a pull request

    .DESCRIPTION
        The Get-GitHubPullRequest cmdlet invokes the GET method of the /repos/{owner}/{repo}/pulls/{pull_number} endpoint (Get a pull request)

        Draft pull requests are available in public repositories with GitHub Free and GitHub Free for organizations, GitHub Pro, and legacy per-repository billing plans, and in public and private repositories with GitHub Team and GitHub Enterprise Cloud. For more information, see GitHub's products (https://docs.github.com/github/getting-started-with-github/githubs-products) in the GitHub Help documentation.

        Lists details of a pull request by providing its number.

        When you get, create (https://docs.github.com/rest/pulls/pulls/#create-a-pull-request), or edit (https://docs.github.com/rest/pulls/pulls#update-a-pull-request) a pull request, GitHub creates a merge commit to test whether the pull request can be automatically merged into the base branch. This test commit is not added to the base branch or the head branch. You can review the status of the test commit using the 'mergeable' key. For more information, see "Checking mergeability of pull requests (https://docs.github.com/rest/guides/getting-started-with-the-git-database-api#checking-mergeability-of-pull-requests)".

        The value of the 'mergeable' attribute can be 'true', 'false', or 'null'. If the value is 'null', then GitHub has started a background job to compute the mergeability. After giving the job time to complete, resubmit the request. When the job finishes, you will see a non-'null' value for the 'mergeable' attribute in the response. If 'mergeable' is 'true', then 'merge_commit_sha' will be the SHA of the _test_ merge commit.

        The value of the 'merge_commit_sha' attribute changes depending on the state of the pull request. Before merging a pull request, the 'merge_commit_sha' attribute holds the SHA of the _test_ merge commit. After merging a pull request, the 'merge_commit_sha' attribute changes depending on how you merged the pull request:

        - If merged as a merge commit (https://docs.github.com/articles/about-merge-methods-on-github/), 'merge_commit_sha' represents the SHA of the merge commit.
        - If merged via a squash (https://docs.github.com/articles/about-merge-methods-on-github/#squashing-your-merge-commits), 'merge_commit_sha' represents the SHA of the squashed commit on the base branch.
        - If rebased (https://docs.github.com/articles/about-merge-methods-on-github/#rebasing-and-merging-your-commits), 'merge_commit_sha' represents the commit that the base branch was updated to.

        Pass the appropriate media type (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types) to fetch diff and patch formats.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw markdown body. Response will include 'body'. This is the default if you do not pass any specific media type.
        - 'application/vnd.github.text+json': Returns a text only representation of the markdown body. Response will include 'body_text'.
        - 'application/vnd.github.html+json': Returns HTML rendered from the body's markdown. Response will include 'body_html'.
        - 'application/vnd.github.full+json': Returns raw, text, and HTML representations. Response will include 'body', 'body_text', and 'body_html'.
        - 'application/vnd.github.diff': For more information, see "git-diff (https://git-scm.com/docs/git-diff)" in the Git documentation. If a diff is corrupt, contact us through the GitHub Support portal (https://support.github.com/). Include the repository name and pull request ID in your message.

        Endpoint: GET /repos/{owner}/{repo}/pulls/{pull_number}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER PullNumber
        The number that identifies the pull request.

        Path parameter [ pull_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubPullRequest -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1

        Invokes GET /repos/{owner}/{repo}/pulls/{pull_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: pulls/get
        Category: pulls / pulls

    .LINK
        https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#get-a-pull-request
        https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequest.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPullRequest')]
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
            Path        = '/repos/{owner}/{repo}/pulls/{pull_number}'
            OperationId = 'pulls/get'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
