function New-GitHubPullRequestRequestCopilotCodeReview {
<#
    .SYNOPSIS
        Request a Copilot code review for a pull request

    .DESCRIPTION
        The New-GitHubPullRequestRequestCopilotCodeReview cmdlet invokes the POST method of the /repos/{owner}/{repo}/pulls/{pull_number}/copilot-code-review endpoint (Request a Copilot code review for a pull request)

        Requests a Copilot code review for a pull request. Every call expresses intent to start a
        new review: if no Copilot review has been requested yet, an initial request is created; if
        the most recent Copilot review has already completed (including if it was later dismissed or
        superseded), a new request is created automatically to continue the review lifecycle. If a
        Copilot code review request is already pending for the pull request, no new request is
        created and the response is '409'.

        If the actor or repository is not eligible for Copilot code review, the actor has no quota
        remaining, or the licensing organization is unavailable, no request is created and the
        response is '422' with a stable 'failure_reason'. A 'review_effort' is accepted only when that
        effort level is available for the repository and actor; an unrecognized or unavailable
        'review_effort' returns '422' with 'failure_reason' 'INVALID_REVIEW_EFFORT'. If
        the actor, repository owner, or requesting application owner has been flagged, the response
        is '403' with 'failure_reason' 'ACTOR_FLAGGED'. If the per-actor or per-owner request rate
        limit is exceeded, the response is '429' with 'failure_reason' 'RATE_LIMITED'. If Copilot
        code review cannot be serviced right now, the response is '503'.

        Existing human and team review requests on the pull request are left unchanged.

        Endpoint: POST /repos/{owner}/{repo}/pulls/{pull_number}/copilot-code-review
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

    .PARAMETER ReviewEffort
        The effort level to use for the Copilot code review. Omit to use the default effort level. Only effort levels available for the repository and actor are accepted. For more information, see Review effort level (https://docs.github.com/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/code-review#review-effort-level).

        Body property [ review_effort ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubPullRequestRequestCopilotCodeReview -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1

        Invokes POST /repos/{owner}/{repo}/pulls/{pull_number}/copilot-code-review

    .EXAMPLE
        New-GitHubPullRequestRequestCopilotCodeReview -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -Body @{ review_effort = 'balanced' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: pulls/request-copilot-code-review
        Category: pulls / copilot-code-review

    .LINK
        https://docs.github.com/rest/pulls/copilot-code-review?apiVersion=2026-03-10#request-a-copilot-code-review-for-a-pull-request
        https://celerium.github.io/Celerium.GitHub/site/Pulls/New-GitHubPullRequestRequestCopilotCodeReview.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewPullRequestRequestCopilotCodeReview')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$PullNumber,

        [string]$ReviewEffort,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PullNumber = 'pull_number' }
        $BodyMap = @{ ReviewEffort = 'review_effort' }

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
            Path        = '/repos/{owner}/{repo}/pulls/{pull_number}/copilot-code-review'
            OperationId = 'pulls/request-copilot-code-review'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Request a Copilot code review for a pull request')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
