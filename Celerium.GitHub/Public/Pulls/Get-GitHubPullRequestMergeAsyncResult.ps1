function Get-GitHubPullRequestMergeAsyncResult {
<#
    .SYNOPSIS
        Get the result of an asynchronous merge

    .DESCRIPTION
        The Get-GitHubPullRequestMergeAsyncResult cmdlet invokes the GET method of the /repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid} endpoint (Get the result of an asynchronous merge)

        Fetches the current result of an asynchronous merge request, identified by the UUID that was returned when the merge was requested.

        While the request's status is 'pending', the response includes the UUID, merge method, merge action, and expected head SHA of the request. Once the asynchronous request completes, its status is one of:

        - 'merged': The pull request was merged into the base branch. The response includes the merge commit OID.
        - 'enqueued': The pull request was added to a merge queue.
        - 'failed': The request failed. The response includes a message describing the failure.

        An 'enqueued' result is final for the merge queue requests and does not mean the pull request has merged. This result does not change when the merge queue later merges the pull request. To get the eventual merge status, check if a pull request has been merged (https://docs.github.com/rest/pulls/pulls#check-if-a-pull-request-has-been-merged).

        The result of an asynchronous merge request is retained for 24 hours after its most recent update. After this window the request expires and this endpoint returns a '404' response for its UUID.

        Endpoint: GET /repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid}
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

    .PARAMETER Uuid
        The UUID of the asynchronous merge request, as returned when the merge was requested.

        Path parameter [ uuid ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubPullRequestMergeAsyncResult -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -Uuid '<uuid>'

        Invokes GET /repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: pulls/get-merge-async-result
        Category: pulls / pulls

    .LINK
        https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#get-the-result-of-an-asynchronous-merge
        https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestMergeAsyncResult.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPullRequestMergeAsyncResult')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$PullNumber,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Uuid,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PullNumber = 'pull_number'; Uuid = 'uuid' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid}'
            OperationId = 'pulls/get-merge-async-result'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
