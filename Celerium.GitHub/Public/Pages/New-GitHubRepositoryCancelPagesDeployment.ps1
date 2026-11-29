function New-GitHubRepositoryCancelPagesDeployment {
<#
    .SYNOPSIS
        Cancel a GitHub Pages deployment

    .DESCRIPTION
        The New-GitHubRepositoryCancelPagesDeployment cmdlet invokes the POST method of the /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel endpoint (Cancel a GitHub Pages deployment)

        Cancels a GitHub Pages deployment.

        The authenticated user must have write permissions for the GitHub Pages site.

        Endpoint: POST /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel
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
        New-GitHubRepositoryCancelPagesDeployment -Owner 'octocat' -Repo 'Hello-World' -PagesDeploymentId @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/cancel-pages-deployment
        Category: pages / pages

    .LINK
        https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#cancel-a-github-pages-deployment
        https://celerium.github.io/Celerium.GitHub/site/Pages/New-GitHubRepositoryCancelPagesDeployment.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryCancelPagesDeployment')]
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
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel'
            OperationId = 'repos/cancel-pages-deployment'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Cancel a GitHub Pages deployment')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
