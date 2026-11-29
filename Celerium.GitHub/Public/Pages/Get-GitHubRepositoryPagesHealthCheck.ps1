function Get-GitHubRepositoryPagesHealthCheck {
<#
    .SYNOPSIS
        Get a DNS health check for GitHub Pages

    .DESCRIPTION
        The Get-GitHubRepositoryPagesHealthCheck cmdlet invokes the GET method of the /repos/{owner}/{repo}/pages/health endpoint (Get a DNS health check for GitHub Pages)

        Gets a health check of the DNS settings for the 'CNAME' record configured for a repository's GitHub Pages.

        The first request to this endpoint returns a '202 Accepted' status and starts an asynchronous background task to get the results for the domain. After the background task completes, subsequent requests to this endpoint return a '200 OK' status with the health check results in the response.

        The authenticated user must be a repository administrator, maintainer, or have the 'manage GitHub Pages settings' permission to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/pages/health
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryPagesHealthCheck -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/pages/health

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-pages-health-check
        Category: pages / pages

    .LINK
        https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-a-dns-health-check-for-github-pages
        https://celerium.github.io/Celerium.GitHub/site/Pages/Get-GitHubRepositoryPagesHealthCheck.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryPagesHealthCheck')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/pages/health'
            OperationId = 'repos/get-pages-health-check'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
