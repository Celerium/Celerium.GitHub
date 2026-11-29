function Set-GitHubPullRequestMergeAsync {
<#
    .SYNOPSIS
        Merge a pull request asynchronously

    .DESCRIPTION
        The Set-GitHubPullRequestMergeAsync cmdlet invokes the PUT method of the /repos/{owner}/{repo}/pulls/{pull_number}/merge-async endpoint (Merge a pull request asynchronously)

        Merges a pull request into the base branch in the background or adds it to a merge queue. Background processing allows certain types of errors to be retried and reduces the risk of timeouts for complex merges.

        This is the required API for merging stacked pull requests. For a stacked pull request, the operation includes all open downstack pull requests.

        A new asynchronous merge request returns a '202' response with a UUID that can be used to fetch the result of the merge (https://docs.github.com/rest/pulls/pulls#get-the-result-of-an-asynchronous-merge). If another asynchronous merge request is already pending for this pull request, a '409' response returns that request's UUID and merge options instead.

        If the pull request is already merged or already in a merge queue, a '200' response is returned immediately. A 'merged' result includes the merge commit OID. An 'enqueued' result means the pull request was added to the merge queue, not that it has merged.

        If the pull request cannot be merged (e.g. because it is closed, or still a draft) this result will be returned immediately with a '400' response status. Branch protection rules and repository rules are not run at this stage, only basic pull request state checks are performed.

        Endpoint: PUT /repos/{owner}/{repo}/pulls/{pull_number}/merge-async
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

    .PARAMETER CommitTitle
        Title for the automatic commit message. Only supported for direct merges.

        Body property [ commit_title ]

    .PARAMETER CommitMessage
        Extra detail to append to automatic commit message. Only supported for direct merges.

        Body property [ commit_message ]

    .PARAMETER Sha
        SHA that pull request head must match to allow merge. If not provided, the current head of the PR at the time of the request will be used; if the PR is pushed in between the merge being requested and being executed, the merge will be cancelled.

    .PARAMETER MergeMethod
        The merge method to use for a direct merge. Only supported for direct merges.

        Body property [ merge_method ]

        Allowed values:
        'merge', 'squash', 'rebase'

    .PARAMETER MergeAction
        The action that will be taken to merge the pull request. 'direct_merge' merges the pull request directly without using a merge queue; 'merge_queue' adds the pull request to a merge queue; 'default' uses a merge queue if one is configured for the target branch, or merges directly otherwise. If omitted, defaults to 'default'.

        Body property [ merge_action ]

        Allowed values:
        'default', 'direct_merge', 'merge_queue'

    .PARAMETER BypassRules
        Whether to bypass repository rules that the authenticated actor is permitted to bypass.

        Body property [ bypass_rules ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubPullRequestMergeAsync -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1

        Invokes PUT /repos/{owner}/{repo}/pulls/{pull_number}/merge-async

    .EXAMPLE
        Set-GitHubPullRequestMergeAsync -Owner 'octocat' -Repo 'Hello-World' -PullNumber 1 -Body @{ commit_title = 'Fix race condition' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: pulls/merge-async
        Category: pulls / pulls

    .LINK
        https://docs.github.com/rest/pulls/pulls?apiVersion=2026-03-10#merge-a-pull-request-asynchronously
        https://celerium.github.io/Celerium.GitHub/site/Pulls/Set-GitHubPullRequestMergeAsync.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'BypassRules')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetPullRequestMergeAsync')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$PullNumber,

        [string]$CommitTitle,

        [string]$CommitMessage,

        [string]$Sha,

        [ValidateSet('merge', 'squash', 'rebase')]
        [string]$MergeMethod,

        [ValidateSet('default', 'direct_merge', 'merge_queue')]
        [string]$MergeAction,

        [switch]$BypassRules,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PullNumber = 'pull_number' }
        $BodyMap = @{ CommitTitle = 'commit_title'; CommitMessage = 'commit_message'; Sha = 'sha'; MergeMethod = 'merge_method'; MergeAction = 'merge_action'; BypassRules = 'bypass_rules' }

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
            Method      = 'PUT'
            Path        = '/repos/{owner}/{repo}/pulls/{pull_number}/merge-async'
            OperationId = 'pulls/merge-async'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Merge a pull request asynchronously')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
