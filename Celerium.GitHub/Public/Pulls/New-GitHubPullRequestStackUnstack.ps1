function New-GitHubPullRequestStackUnstack {
<#
    .SYNOPSIS
        Remove pull requests from a pull request stack

    .DESCRIPTION
        The New-GitHubPullRequestStackUnstack cmdlet invokes the POST method of the /repos/{owner}/{repo}/stacks/{stack_number}/unstack endpoint (Remove pull requests from a pull request stack)

        Removes the unmerged pull requests from a stack. Pull requests that cannot be
        unstacked (for example, those that are queued for merge) are left in place. When pull requests remain in the stack, the updated
        stack is returned with a '200'. When no pull requests remain, the stack is
        dissolved and a '204' is returned.

        Endpoint: POST /repos/{owner}/{repo}/stacks/{stack_number}/unstack
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER StackNumber
        The number that identifies the pull request stack.

        Path parameter [ stack_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubPullRequestStackUnstack -Owner 'octocat' -Repo 'Hello-World' -StackNumber 1

        Invokes POST /repos/{owner}/{repo}/stacks/{stack_number}/unstack

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: pull-request-stacks/unstack
        Category: pulls / stacks

    .LINK
        https://docs.github.com/rest/pulls/stacks?apiVersion=2026-03-10#remove-pull-requests-from-a-pull-request-stack
        https://celerium.github.io/Celerium.GitHub/site/Pulls/New-GitHubPullRequestStackUnstack.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewPullRequestStackUnstack')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$StackNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; StackNumber = 'stack_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/stacks/{stack_number}/unstack'
            OperationId = 'pull-request-stacks/unstack'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Remove pull requests from a pull request stack')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
