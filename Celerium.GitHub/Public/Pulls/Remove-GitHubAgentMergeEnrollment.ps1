function Remove-GitHubAgentMergeEnrollment {
<#
    .SYNOPSIS
        Disable Agent Merge for a pull request

    .DESCRIPTION
        The Remove-GitHubAgentMergeEnrollment cmdlet invokes the DELETE method of the /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge endpoint (Disable Agent Merge for a pull request)

        Disables Agent Merge for a pull request.

        You must have write access to the repository. Disabling does not require
        enrollment eligibility: your Copilot subscription, coding-agent and Automations
        policies, the Agent Merge execution flag, pull request state, stack membership,
        and repository archive state do not prevent cleanup. Authentication, token
        repository selection, and "Agent tasks" write permission remain required.

        OAuth app tokens and personal access tokens (classic) need the repo scope for private or internal repositories, or the public_repo scope for public repositories.

        Endpoint: DELETE /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER PullNumber
        The number that identifies the pull request.

        Path parameter [ pull_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubAgentMergeEnrollment -Owner 'octocat' -Repo 'Hello-World' -PullNumber 42

        Invokes DELETE /agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agent-merge/delete-agent-merge-enrollment
        Category: pulls / agent-merge

    .LINK
        https://docs.github.com/rest/pulls/agent-merge?apiVersion=2026-03-10#disable-agent-merge-for-a-pull-request
        https://celerium.github.io/Celerium.GitHub/site/Pulls/Remove-GitHubAgentMergeEnrollment.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveAgentMergeEnrollment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$PullNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PullNumber = 'pull_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge'
            OperationId = 'agent-merge/delete-agent-merge-enrollment'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Disable Agent Merge for a pull request')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
