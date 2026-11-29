function Set-GitHubGistComment {
<#
    .SYNOPSIS
        Update a gist comment

    .DESCRIPTION
        The Set-GitHubGistComment cmdlet invokes the PATCH method of the /gists/{gist_id}/comments/{comment_id} endpoint (Update a gist comment)

        Updates a comment on a gist.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw markdown. This is the default if you do not pass any specific media type.

        Endpoint: PATCH /gists/{gist_id}/comments/{comment_id}
        API version: 2026-03-10

    .PARAMETER GistId
        The unique identifier of the gist.

        Path parameter [ gist_id ]

    .PARAMETER CommentId
        The unique identifier of the comment.

        Path parameter [ comment_id ]

    .PARAMETER BodyText
        The comment text.

        Required unless -Body is used

        Body property [ body ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubGistComment -GistId '<gist_id>' -CommentId 1 -BodyText 'This is an update to a comment in a gist' -Body @{ key = 'value' }

        Invokes PATCH /gists/{gist_id}/comments/{comment_id}

    .EXAMPLE
        Set-GitHubGistComment -GistId '<gist_id>' -CommentId 1 -Body @{ body = 'This is an update to a comment in a gist' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: gists/update-comment
        Category: gists / comments
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/gists/comments?apiVersion=2026-03-10#update-a-gist-comment
        https://celerium.github.io/Celerium.GitHub/site/Gists/Set-GitHubGistComment.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetGistComment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$GistId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$CommentId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$BodyText,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ GistId = 'gist_id'; CommentId = 'comment_id' }
        $BodyMap = @{ BodyText = 'body' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PATCH'
            Path        = '/gists/{gist_id}/comments/{comment_id}'
            OperationId = 'gists/update-comment'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a gist comment')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
