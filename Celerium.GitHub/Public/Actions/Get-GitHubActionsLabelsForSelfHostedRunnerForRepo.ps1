function Get-GitHubActionsLabelsForSelfHostedRunnerForRepo {
<#
    .SYNOPSIS
        List labels for a self-hosted runner for a repository

    .DESCRIPTION
        The Get-GitHubActionsLabelsForSelfHostedRunnerForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runners/{runner_id}/labels endpoint (List labels for a self-hosted runner for a repository)

        Lists all labels for a self-hosted runner configured in a repository.

        Authenticated users must have admin access to the repository to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/actions/runners/{runner_id}/labels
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
        Get-GitHubActionsLabelsForSelfHostedRunnerForRepo -Owner 'octocat' -Repo 'Hello-World' -RunnerId 1

        Invokes GET /repos/{owner}/{repo}/actions/runners/{runner_id}/labels

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/list-labels-for-self-hosted-runner-for-repo
        Category: actions / self-hosted-runners

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#list-labels-for-a-self-hosted-runner-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsLabelsForSelfHostedRunnerForRepo.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsLabelsForSelfHostedRunnerForRepo')]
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
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/runners/{runner_id}/labels'
            OperationId = 'actions/list-labels-for-self-hosted-runner-for-repo'
            PathParameters = $PathValues
            PaginationProperty = 'labels'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
