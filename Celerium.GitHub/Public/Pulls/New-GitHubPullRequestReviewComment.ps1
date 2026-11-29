function New-GitHubPullRequestReviewComment {
<#
    .SYNOPSIS
        Create a review comment for a pull request

    .DESCRIPTION
        The New-GitHubPullRequestReviewComment cmdlet invokes the POST method of the /repos/{owner}/{repo}/pulls/{pull_number}/comments endpoint (Create a review comment for a pull request)

        Creates a review comment on the diff of a specified pull request. To add a regular comment to a pull request timeline, see "Create an issue comment (https://docs.github.com/rest/issues/comments#create-an-issue-comment)."

        If your comment applies to more than one line in the pull request diff, you should use the parameters 'line', 'side', and optionally 'start_line' and 'start_side' in your request.

        The 'position' parameter is closing down. If you use 'position', the 'line', 'side', 'start_line', and 'start_side' parameters are not required.

        This endpoint triggers notifications (https://docs.github.com/github/managing-subscriptions-and-notifications-on-github/about-notifications). Creating content too quickly using this endpoint may result in secondary rate limiting. For more information, see "Rate limits for the API (https://docs.github.com/rest/using-the-rest-api/rate-limits-for-the-rest-api#about-secondary-rate-limits)"
        and "Best practices for using the REST API (https://docs.github.com/rest/guides/best-practices-for-using-the-rest-api)."

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github-commitcomment.raw+json': Returns the raw markdown body. Response will include 'body'. This is the default if you do not pass any specific media type.
        - 'application/vnd.github-commitcomment.text+json': Returns a text only representation of the markdown body. Response will include 'body_text'.
        - 'application/vnd.github-commitcomment.html+json': Returns HTML rendered from the body's markdown. Response will include 'body_html'.
        - 'application/vnd.github-commitcomment.full+json': Returns raw, text, and HTML representations. Response will include 'body', 'body_text', and 'body_html'.

        Endpoint: POST /repos/{owner}/{repo}/pulls/{pull_number}/comments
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

    .PARAMETER BodyText
        The text of the review comment.

        Required unless -Body is used

        Body property [ body ]

    .PARAMETER CommitId
        The SHA of the commit needing a comment. Not using the latest commit SHA may render your comment outdated if a subsequent commit modifies the line you specify as the 'position'.

        Required unless -Body is used

        Body property [ commit_id ]

    .PARAMETER Path
        The relative path to the file that necessitates a comment.

        Required unless -Body is used

    .PARAMETER Position
        This parameter is closing down. Use 'line' instead. The position in the diff where you want to add a review comment. Note this value is not the same as the line number in the file. The position value equals the number of lines down from the first "@@" hunk header in the file you want to add a comment. The line just below the "@@" line is position 1, the next line is position 2, and so on. The position in the diff continues to increase through lines of whitespace and additional hunks until the beginning of a new file.

        This property is deprecated

    .PARAMETER Side
        In a split diff view, the side of the diff that the pull request's changes appear on. Can be 'LEFT' or 'RIGHT'. Use 'LEFT' for deletions that appear in red. Use 'RIGHT' for additions that appear in green or unchanged lines that appear in white and are shown for context. For a multi-line comment, side represents whether the last line of the comment range is a deletion or addition. For more information, see "Diff view options (https://docs.github.com/articles/about-comparing-branches-in-pull-requests#diff-view-options)" in the GitHub Help documentation.

        Allowed values:
        'LEFT', 'RIGHT'

    .PARAMETER Line
        Required unless using 'subject_type:file'. The line of the blob in the pull request diff that the comment applies to. For a multi-line comment, the last line of the range that your comment applies to.

    .PARAMETER StartLine
        Required when using multi-line comments unless using 'in_reply_to'. The 'start_line' is the first line in the pull request diff that your multi-line comment applies to. To learn more about multi-line comments, see "Commenting on a pull request (https://docs.github.com/articles/commenting-on-a-pull-request#adding-line-comments-to-a-pull-request)" in the GitHub Help documentation.

        Body property [ start_line ]

    .PARAMETER StartSide
        Required when using multi-line comments unless using 'in_reply_to'. The 'start_side' is the starting side of the diff that the comment applies to. Can be 'LEFT' or 'RIGHT'. To learn more about multi-line comments, see "Commenting on a pull request (https://docs.github.com/articles/commenting-on-a-pull-request#adding-line-comments-to-a-pull-request)" in the GitHub Help documentation. See 'side' in this table for additional context.

        Body property [ start_side ]

        Allowed values:
        'LEFT', 'RIGHT', 'side'

    .PARAMETER InReplyTo
        The ID of the review comment to reply to. To find the ID of a review comment with "List review comments on a pull request" (#list-review-comments-on-a-pull-request). When specified, all parameters other than 'body' in the request body are ignored.

        Body property [ in_reply_to ]

    .PARAMETER SubjectType
        The level at which the comment is targeted.

        Body property [ subject_type ]

        Allowed values:
        'line', 'file'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubPullRequestReviewComment -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -BodyText 'Great stuff!' -CommitId '6dcb09b5b57875f334f61aebed695e2e4193db5e' -Path 'file1.txt' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/pulls/{pull_number}/comments

    .EXAMPLE
        New-GitHubPullRequestReviewComment -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -Body @{ body = 'Great stuff!' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: pulls/create-review-comment
        Category: pulls / comments

    .LINK
        https://docs.github.com/rest/pulls/comments?apiVersion=2026-03-10#create-a-review-comment-for-a-pull-request
        https://celerium.github.io/Celerium.GitHub/site/Pulls/New-GitHubPullRequestReviewComment.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewPullRequestReviewComment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$PullNumber,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$BodyText,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$CommitId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Path,

        [long]$Position,

        [ValidateSet('LEFT', 'RIGHT')]
        [string]$Side,

        [long]$Line,

        [long]$StartLine,

        [ValidateSet('LEFT', 'RIGHT', 'side')]
        [string]$StartSide,

        [long]$InReplyTo,

        [ValidateSet('line', 'file')]
        [string]$SubjectType,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PullNumber = 'pull_number' }
        $BodyMap = @{ BodyText = 'body'; CommitId = 'commit_id'; Path = 'path'; Position = 'position'; Side = 'side'; Line = 'line'; StartLine = 'start_line'; StartSide = 'start_side'; InReplyTo = 'in_reply_to'; SubjectType = 'subject_type' }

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
            Path        = '/repos/{owner}/{repo}/pulls/{pull_number}/comments'
            OperationId = 'pulls/create-review-comment'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a review comment for a pull request')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
