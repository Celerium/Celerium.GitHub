function Remove-GitHubActionsAllCustomLabelsFromSelfHostedRunnerForRepo {
<#
    .SYNOPSIS
        Remove all custom labels from a self-hosted runner for a repository

    .DESCRIPTION
        The Remove-GitHubActionsAllCustomLabelsFromSelfHostedRunnerForRepo cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/actions/runners/{runner_id}/labels endpoint (Remove all custom labels from a self-hosted runner for a repository)

        Remove all custom labels from a self-hosted runner configured in a
        repository. Returns the remaining read-only labels from the runner.

        Authenticated users must have admin access to the repository to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}/labels
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER RunnerId
        Unique identifier of the self-hosted runner.

        Path parameter [ runner_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubActionsAllCustomLabelsFromSelfHostedRunnerForRepo -Owner 'octocat' -Repo 'Hello-World' -RunnerId 1

        Invokes DELETE /repos/{owner}/{repo}/actions/runners/{runner_id}/labels

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/remove-all-custom-labels-from-self-hosted-runner-for-repo
        Category: actions / self-hosted-runners

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#remove-all-custom-labels-from-a-self-hosted-runner-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsAllCustomLabelsFromSelfHostedRunnerForRepo.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsAllCustomLabelsFromSelfHostedRunnerForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RunnerId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RunnerId = 'runner_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/actions/runners/{runner_id}/labels'
            OperationId = 'actions/remove-all-custom-labels-from-self-hosted-runner-for-repo'
            PathParameters = $PathValues
            PaginationProperty = 'labels'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove all custom labels from a self-hosted runner for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
