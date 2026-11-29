function Get-GitHubRepositoryCommitComment {
<#
    .SYNOPSIS
        Get a commit comment

    .DESCRIPTION
        The Get-GitHubRepositoryCommitComment cmdlet invokes the GET method of the /repos/{owner}/{repo}/comments/{comment_id} endpoint (Get a commit comment)

        Gets a specified commit comment.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github-commitcomment.raw+json': Returns the raw markdown body. Response will include 'body'. This is the default if you do not pass any specific media type.
        - 'application/vnd.github-commitcomment.text+json': Returns a text only representation of the markdown body. Response will include 'body_text'.
        - 'application/vnd.github-commitcomment.html+json': Returns HTML rendered from the body's markdown. Response will include 'body_html'.
        - 'application/vnd.github-commitcomment.full+json': Returns raw, text, and HTML representations. Response will include 'body', 'body_text', and 'body_html'.

        Endpoint: GET /repos/{owner}/{repo}/comments/{comment_id}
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryCommitComment -Owner 'octocat' -Repo 'Hello-World' -CommentId 1

        Invokes GET /repos/{owner}/{repo}/comments/{comment_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-commit-comment
        Category: commits / comments

    .LINK
        https://docs.github.com/rest/commits/comments?apiVersion=2026-03-10#get-a-commit-comment
        https://celerium.github.io/Celerium.GitHub/site/Commits/Get-GitHubRepositoryCommitComment.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCommitComment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$CommentId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CommentId = 'comment_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/comments/{comment_id}'
            OperationId = 'repos/get-commit-comment'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
