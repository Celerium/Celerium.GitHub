function Remove-GitHubRepositoryDeployment {
<#
    .SYNOPSIS
        Delete a deployment

    .DESCRIPTION
        The Remove-GitHubRepositoryDeployment cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/deployments/{deployment_id} endpoint (Delete a deployment)

        If the repository only has one deployment, you can delete the deployment regardless of its status. If the repository has more than one deployment, you can only delete inactive deployments. This ensures that repositories with multiple deployments will always have an active deployment.

        To set a deployment as inactive, you must:

        - Create a new deployment that is active so that the system has a record of the current state, then delete the previously active deployment.
        - Mark the active deployment as inactive by adding any non-successful deployment status.

        For more information, see "Create a deployment (https://docs.github.com/rest/deployments/deployments/#create-a-deployment)" and "Create a deployment status (https://docs.github.com/rest/deployments/statuses#create-a-deployment-status)."

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repo_deployment' scope to use this endpoint.

        Endpoint: DELETE /repos/{owner}/{repo}/deployments/{deployment_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER DeploymentId
        deployment_id parameter

        Path parameter [ deployment_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubRepositoryDeployment -Owner 'octocat' -Repo 'Hello-World' -DeploymentId 1

        Invokes DELETE /repos/{owner}/{repo}/deployments/{deployment_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/delete-deployment
        Category: deployments / deployments

    .LINK
        https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#delete-a-deployment
        https://celerium.github.io/Celerium.GitHub/site/Deployments/Remove-GitHubRepositoryDeployment.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveRepositoryDeployment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$DeploymentId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; DeploymentId = 'deployment_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/deployments/{deployment_id}'
            OperationId = 'repos/delete-deployment'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a deployment')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
