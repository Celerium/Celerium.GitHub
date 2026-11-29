function Get-GitHubAppRepoInstallation {
<#
    .SYNOPSIS
        Get a repository installation for the authenticated app

    .DESCRIPTION
        The Get-GitHubAppRepoInstallation cmdlet invokes the GET method of the /repos/{owner}/{repo}/installation endpoint (Get a repository installation for the authenticated app)

        Enables an authenticated GitHub App to find the repository's installation information. The installation's account type will be either an organization or a user account, depending which account the repository belongs to.

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/installation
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
        Get-GitHubAppRepoInstallation -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/installation

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/get-repo-installation
        Category: apps / apps
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-a-repository-installation-for-the-authenticated-app
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppRepoInstallation.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppRepoInstallation')]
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
            Path        = '/repos/{owner}/{repo}/installation'
            OperationId = 'apps/get-repo-installation'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
