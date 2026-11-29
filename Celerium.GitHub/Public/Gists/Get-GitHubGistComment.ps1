function Get-GitHubGistComment {
<#
    .SYNOPSIS
        Get a gist comment

    .DESCRIPTION
        The Get-GitHubGistComment cmdlet invokes the GET method of the /gists/{gist_id}/comments/{comment_id} endpoint (Get a gist comment)

        Gets a comment on a gist.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw markdown. This is the default if you do not pass any specific media type.

        Endpoint: GET /gists/{gist_id}/comments/{comment_id}
        API version: 2026-03-10

    .PARAMETER GistId
        The unique identifier of the gist.

        Path parameter [ gist_id ]

    .PARAMETER CommentId
        The unique identifier of the comment.

        Path parameter [ comment_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubGistComment -GistId '<gist_id>' -CommentId 1

        Invokes GET /gists/{gist_id}/comments/{comment_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: gists/get-comment
        Category: gists / comments
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#get-a-gist-comment
        https://celerium.github.io/Celerium.GitHub/site/Gists/Get-GitHubGistComment.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHGistComment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$GistId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$CommentId,

        [string]$Accept
    )

    process {

        $PathMap = @{ GistId = 'gist_id'; CommentId = 'comment_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/gists/{gist_id}/comments/{comment_id}'
            OperationId = 'gists/get-comment'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
