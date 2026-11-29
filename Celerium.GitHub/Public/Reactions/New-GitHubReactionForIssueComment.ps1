function New-GitHubReactionForIssueComment {
<#
    .SYNOPSIS
        Create reaction for an issue comment

    .DESCRIPTION
        The New-GitHubReactionForIssueComment cmdlet invokes the POST method of the /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions endpoint (Create reaction for an issue comment)

        Create a reaction to an issue comment (https://docs.github.com/rest/issues/comments#get-an-issue-comment). A response with an HTTP '200' status means that you already added the reaction type to this issue comment.

        Endpoint: POST /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions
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
        The reaction type (https://docs.github.com/rest/reactions/reactions#about-reactions) to add to the issue comment.

        Required unless -Body is used

        Allowed values:
        '+1', '-1', 'laugh', 'confused', 'heart', 'hooray', 'rocket', 'eyes'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubReactionForIssueComment -Owner 'octocat' -Repo 'Hello-World' -CommentId 1 -Content '+1' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/issues/comments/{comment_id}/reactions

    .EXAMPLE
        New-GitHubReactionForIssueComment -Owner 'octocat' -Repo 'Hello-World' -CommentId 1 -Body @{ content = '+1' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: reactions/create-for-issue-comment
        Category: reactions / reactions

    .LINK
        https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#create-reaction-for-an-issue-comment
        https://celerium.github.io/Celerium.GitHub/site/Reactions/New-GitHubReactionForIssueComment.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewReactionForIssueComment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$CommentId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('+1', '-1', 'laugh', 'confused', 'heart', 'hooray', 'rocket', 'eyes')]
        [string]$Content,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CommentId = 'comment_id' }
        $BodyMap = @{ Content = 'content' }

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
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/issues/comments/{comment_id}/reactions'
            OperationId = 'reactions/create-for-issue-comment'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create reaction for an issue comment')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
