function Get-GitHubRepositoryPagesDeployment {
<#
    .SYNOPSIS
        Get the status of a GitHub Pages deployment

    .DESCRIPTION
        The Get-GitHubRepositoryPagesDeployment cmdlet invokes the GET method of the /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id} endpoint (Get the status of a GitHub Pages deployment)

        Gets the current status of a GitHub Pages deployment.

        The authenticated user must have read permission for the GitHub Pages site.

        Endpoint: GET /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER PagesDeploymentId
        The ID of the Pages deployment. You can also give the commit SHA of the deployment.

        Path parameter [ pages_deployment_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryPagesDeployment -Owner 'octocat' -Repo 'Hello-World' -PagesDeploymentId @{ key = 'value' }

        Invokes GET /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-pages-deployment
        Category: pages / pages

    .LINK
        https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-the-status-of-a-github-pages-deployment
        https://celerium.github.io/Celerium.GitHub/site/Pages/Get-GitHubRepositoryPagesDeployment.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryPagesDeployment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [object]$PagesDeploymentId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PagesDeploymentId = 'pages_deployment_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}'
            OperationId = 'repos/get-pages-deployment'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
