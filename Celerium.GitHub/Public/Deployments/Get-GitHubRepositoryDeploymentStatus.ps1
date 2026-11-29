function Get-GitHubRepositoryDeploymentStatus {
<#
    .SYNOPSIS
        Get a deployment status

    .DESCRIPTION
        The Get-GitHubRepositoryDeploymentStatus cmdlet invokes the GET method of the /repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id} endpoint (Get a deployment status)

        Users with pull access can view a deployment status for a deployment:

        Endpoint: GET /repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}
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

    .PARAMETER StatusId
        The status_id value of the request

        Path parameter [ status_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryDeploymentStatus -Owner 'octocat' -Repo 'Hello-World' -DeploymentId 1 -StatusId 1

        Invokes GET /repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-deployment-status
        Category: deployments / statuses

    .LINK
        https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#get-a-deployment-status
        https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryDeploymentStatus.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryDeploymentStatus')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$DeploymentId,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$StatusId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; DeploymentId = 'deployment_id'; StatusId = 'status_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}'
            OperationId = 'repos/get-deployment-status'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
