function New-GitHubPullRequestSubmitReview {
<#
    .SYNOPSIS
        Submit a review for a pull request

    .DESCRIPTION
        The New-GitHubPullRequestSubmitReview cmdlet invokes the POST method of the /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/events endpoint (Submit a review for a pull request)

        Submits a pending review for a pull request. For more information about creating a pending review for a pull request, see "Create a review for a pull request (https://docs.github.com/rest/pulls/reviews#create-a-review-for-a-pull-request)."

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github-commitcomment.raw+json': Returns the raw markdown body. Response will include 'body'. This is the default if you do not pass any specific media type.
        - 'application/vnd.github-commitcomment.text+json': Returns a text only representation of the markdown body. Response will include 'body_text'.
        - 'application/vnd.github-commitcomment.html+json': Returns HTML rendered from the body's markdown. Response will include 'body_html'.
        - 'application/vnd.github-commitcomment.full+json': Returns raw, text, and HTML representations. Response will include 'body', 'body_text', and 'body_html'.

        Endpoint: POST /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/events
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

    .PARAMETER ReviewId
        The unique identifier of the review.

        Path parameter [ review_id ]

    .PARAMETER BodyEvent
        The review action you want to perform. The review actions include: 'APPROVE', 'REQUEST_CHANGES', or 'COMMENT'. When you leave this blank, the API returns _HTTP 422 (Unrecognizable entity)_ and sets the review action state to 'PENDING', which means you will need to re-submit the pull request review using a review action.

        Required unless -Body is used

        Body property [ event ]

        Allowed values:
        'APPROVE', 'REQUEST_CHANGES', 'COMMENT'

    .PARAMETER BodyText
        The body text of the pull request review

        Body property [ body ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubPullRequestSubmitReview -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -ReviewId 1 -BodyEvent 'APPROVE' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/events

    .EXAMPLE
        New-GitHubPullRequestSubmitReview -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -ReviewId 1 -Body @{ event = 'APPROVE' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: pulls/submit-review
        Category: pulls / reviews

    .LINK
        https://docs.github.com/rest/pulls/reviews?apiVersion=2026-03-10#submit-a-review-for-a-pull-request
        https://celerium.github.io/Celerium.GitHub/site/Pulls/New-GitHubPullRequestSubmitReview.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewPullRequestSubmitReview')]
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
        [long]$ReviewId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('APPROVE', 'REQUEST_CHANGES', 'COMMENT')]
        [string]$BodyEvent,

        [string]$BodyText,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PullNumber = 'pull_number'; ReviewId = 'review_id' }
        $BodyMap = @{ BodyEvent = 'event'; BodyText = 'body' }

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
            Path        = '/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/events'
            OperationId = 'pulls/submit-review'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Submit a review for a pull request')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
