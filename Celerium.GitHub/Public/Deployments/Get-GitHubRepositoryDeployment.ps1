function Get-GitHubRepositoryDeployment {
<#
    .SYNOPSIS
        Get a deployment

    .DESCRIPTION
        The Get-GitHubRepositoryDeployment cmdlet invokes the GET method of the /repos/{owner}/{repo}/deployments/{deployment_id} endpoint (Get a deployment)

        Endpoint: GET /repos/{owner}/{repo}/deployments/{deployment_id}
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
        Get-GitHubRepositoryDeployment -Owner 'octocat' -Repo 'Hello-World' -DeploymentId 1

        Invokes GET /repos/{owner}/{repo}/deployments/{deployment_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-deployment
        Category: deployments / deployments

    .LINK
        https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#get-a-deployment
        https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryDeployment.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryDeployment')]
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
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/deployments/{deployment_id}'
            OperationId = 'repos/get-deployment'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
