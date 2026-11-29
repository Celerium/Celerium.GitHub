function Remove-GitHubIssueUnlock {
<#
    .SYNOPSIS
        Unlock an issue

    .DESCRIPTION
        The Remove-GitHubIssueUnlock cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/issues/{issue_number}/lock endpoint (Unlock an issue)

        Users with push access can unlock an issue's conversation.

        Endpoint: DELETE /repos/{owner}/{repo}/issues/{issue_number}/lock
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubIssueUnlock -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1

        Invokes DELETE /repos/{owner}/{repo}/issues/{issue_number}/lock

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/unlock
        Category: issues / issues

    .LINK
        https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#unlock-an-issue
        https://celerium.github.io/Celerium.GitHub/site/Issues/Remove-GitHubIssueUnlock.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveIssueUnlock')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/lock'
            OperationId = 'issues/unlock'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Unlock an issue')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
