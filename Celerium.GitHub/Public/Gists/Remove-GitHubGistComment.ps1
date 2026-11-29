function Remove-GitHubGistComment {
<#
    .SYNOPSIS
        Delete a gist comment

    .DESCRIPTION
        The Remove-GitHubGistComment cmdlet invokes the DELETE method of the /gists/{gist_id}/comments/{comment_id} endpoint (Delete a gist comment)

        Endpoint: DELETE /gists/{gist_id}/comments/{comment_id}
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
        Remove-GitHubGistComment -GistId '<gist_id>' -CommentId 1

        Invokes DELETE /gists/{gist_id}/comments/{comment_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: gists/delete-comment
        Category: gists / comments
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#delete-a-gist-comment
        https://celerium.github.io/Celerium.GitHub/site/Gists/Remove-GitHubGistComment.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveGistComment')]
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
            Method      = 'DELETE'
            Path        = '/gists/{gist_id}/comments/{comment_id}'
            OperationId = 'gists/delete-comment'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a gist comment')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
