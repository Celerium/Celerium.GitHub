function Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg {
<#
    .SYNOPSIS
        Remove repository access to a self-hosted runner group in an organization

    .DESCRIPTION
        The Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg cmdlet invokes the DELETE method of the /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id} endpoint (Remove repository access to a self-hosted runner group in an organization)

        Removes a repository from the list of selected repositories that can access a self-hosted runner group. The runner group must have 'visibility' set to 'selected'. For more information, see "Create a self-hosted runner group for an organization (#create-a-self-hosted-runner-group-for-an-organization)."

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RunnerGroupId
        Unique identifier of the self-hosted runner group.

        Path parameter [ runner_group_id ]

    .PARAMETER RepositoryId
        The unique identifier of the repository.

        Path parameter [ repository_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg -Org 'github' -RunnerGroupId 1 -RepositoryId 1

        Invokes DELETE /orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/remove-repo-access-to-self-hosted-runner-group-in-org
        Category: actions / self-hosted-runner-groups

    .LINK
        https://docs.github.com/rest/actions/self-hosted-runner-groups?apiVersion=2026-03-10#remove-repository-access-to-a-self-hosted-runner-group-in-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsRepoAccessToSelfHostedRunnerGroupInOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsRepoAccessToSelfHostedRunnerGroupInOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RunnerGroupId,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RepositoryId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RunnerGroupId = 'runner_group_id'; RepositoryId = 'repository_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/actions/runner-groups/{runner_group_id}/repositories/{repository_id}'
            OperationId = 'actions/remove-repo-access-to-self-hosted-runner-group-in-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove repository access to a self-hosted runner group in an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
