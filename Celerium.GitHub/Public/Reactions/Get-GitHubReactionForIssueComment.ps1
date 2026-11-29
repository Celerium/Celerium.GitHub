function Get-GitHubReactionForIssueComment {
<#
    .SYNOPSIS
        List reactions for an issue comment

    .DESCRIPTION
        The Get-GitHubReactionForIssueComment cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions endpoint (List reactions for an issue comment)

        List the reactions to an issue comment (https://docs.github.com/rest/issues/comments#get-an-issue-comment).

        Endpoint: GET /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER CommentId
        The unique identifier of the comment.

        Path parameter [ comment_id ]

    .PARAMETER Content
        Returns a single reaction type (https://docs.github.com/rest/reactions/reactions#about-reactions). Omit this parameter to list all reactions to an issue comment.

        Query parameter [ content ]

        Allowed values:
        '+1', '-1', 'laugh', 'confused', 'heart', 'hooray', 'rocket', 'eyes'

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
        Get-GitHubReactionForIssueComment -Owner 'octocat' -Repo 'Hello-World' -CommentId 1

        Invokes GET /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions

    .EXAMPLE
        Get-GitHubReactionForIssueComment -Owner 'octocat' -Repo 'Hello-World' -CommentId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: reactions/list-for-issue-comment
        Category: reactions / reactions

    .LINK
        https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#list-reactions-for-an-issue-comment
        https://celerium.github.io/Celerium.GitHub/site/Reactions/Get-GitHubReactionForIssueComment.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHReactionForIssueComment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$CommentId,

        [ValidateSet('+1', '-1', 'laugh', 'confused', 'heart', 'hooray', 'rocket', 'eyes')]
        [string]$Content,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CommentId = 'comment_id' }
        $QueryMap = @{ Content = 'content'; PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/repos/{owner}/{repo}/issues/comments/{comment_id}/reactions'
            OperationId = 'reactions/list-for-issue-comment'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
