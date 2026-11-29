function Get-GitHubPullRequestRequestedReviewers {
<#
    .SYNOPSIS
        Get all requested reviewers for a pull request

    .DESCRIPTION
        The Get-GitHubPullRequestRequestedReviewers cmdlet invokes the GET method of the /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers endpoint (Get all requested reviewers for a pull request)

        Gets the users or teams whose review is requested for a pull request. Once a requested reviewer submits a review, they are no longer considered a requested reviewer. Their review will instead be returned by the List reviews for a pull request (https://docs.github.com/rest/pulls/reviews#list-reviews-for-a-pull-request) operation.

        Endpoint: GET /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers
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
        Get-GitHubPullRequestRequestedReviewers -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1

        Invokes GET /repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: pulls/list-requested-reviewers
        Category: pulls / review-requests

    .LINK
        https://docs.github.com/rest/pulls/review-requests?apiVersion=2026-03-10#get-all-requested-reviewers-for-a-pull-request
        https://celerium.github.io/Celerium.GitHub/site/Pulls/Get-GitHubPullRequestRequestedReviewers.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPullRequestRequestedReviewers')]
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
            Path        = '/repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers'
            OperationId = 'pulls/list-requested-reviewers'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
