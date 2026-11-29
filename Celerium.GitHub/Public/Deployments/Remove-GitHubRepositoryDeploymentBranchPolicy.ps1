function Remove-GitHubRepositoryDeploymentBranchPolicy {
<#
    .SYNOPSIS
        Delete a deployment branch policy

    .DESCRIPTION
        The Remove-GitHubRepositoryDeploymentBranchPolicy cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id} endpoint (Delete a deployment branch policy)

        Deletes a deployment branch or tag policy for an environment.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: DELETE /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER EnvironmentName
        The name of the environment. The name must be URL encoded. For example, any slashes in the name must be replaced with '%2F'.

        Path parameter [ environment_name ]

    .PARAMETER BranchPolicyId
        The unique identifier of the branch policy.

        Path parameter [ branch_policy_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubRepositoryDeploymentBranchPolicy -Owner 'octocat' -Repo 'Hello-World' -EnvironmentName '<environment_name>' -BranchPolicyId 1

        Invokes DELETE /repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/delete-deployment-branch-policy
        Category: deployments / branch-policies

    .LINK
        https://docs.github.com/rest/deployments/branch-policies?apiVersion=2026-03-10#delete-a-deployment-branch-policy
        https://celerium.github.io/Celerium.GitHub/site/Deployments/Remove-GitHubRepositoryDeploymentBranchPolicy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveRepositoryDeploymentBranchPolicy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$EnvironmentName,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$BranchPolicyId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; EnvironmentName = 'environment_name'; BranchPolicyId = 'branch_policy_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}'
            OperationId = 'repos/delete-deployment-branch-policy'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a deployment branch policy')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
