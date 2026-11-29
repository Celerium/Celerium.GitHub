function New-GitHubIssueDismissSuggestion {
<#
    .SYNOPSIS
        Dismiss an issue suggestion

    .DESCRIPTION
        The New-GitHubIssueDismissSuggestion cmdlet invokes the POST method of the /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/dismiss endpoint (Dismiss an issue suggestion)

        Dismisses a pending suggestion on an issue. Transitions the suggestion to 'dismissed' without applying any change or creating a timeline event.

        Requires triage access to the repository. This endpoint only supports issues, not pull requests.

        Endpoint: POST /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/dismiss
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER IssueNumber
        The number that identifies the issue.

        Path parameter [ issue_number ]

    .PARAMETER SuggestionId
        The unique identifier of the suggestion.

        Path parameter [ suggestion_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubIssueDismissSuggestion -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -SuggestionId 1

        Invokes POST /repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/dismiss

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/dismiss-suggestion
        Category: issues / issues

    .LINK
        https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#dismiss-an-issue-suggestion
        https://celerium.github.io/Celerium.GitHub/site/Issues/New-GitHubIssueDismissSuggestion.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewIssueDismissSuggestion')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$SuggestionId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number'; SuggestionId = 'suggestion_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/dismiss'
            OperationId = 'issues/dismiss-suggestion'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Dismiss an issue suggestion')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
