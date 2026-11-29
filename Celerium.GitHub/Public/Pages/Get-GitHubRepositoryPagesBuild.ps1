function Get-GitHubRepositoryPagesBuild {
<#
    .SYNOPSIS
        Get GitHub Pages build

    .DESCRIPTION
        The Get-GitHubRepositoryPagesBuild cmdlet invokes the GET method of the /repos/{owner}/{repo}/pages/builds/{build_id} endpoint (Get GitHub Pages build)

        Gets information about a GitHub Pages build.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/pages/builds/{build_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER BuildId
        The build_id value of the request

        Path parameter [ build_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryPagesBuild -Owner 'octocat' -Repo 'Hello-World' -BuildId 1

        Invokes GET /repos/{owner}/{repo}/pages/builds/{build_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-pages-build
        Category: pages / pages

    .LINK
        https://docs.github.com/rest/pages/pages?apiVersion=2026-03-10#get-apiname-pages-build
        https://celerium.github.io/Celerium.GitHub/site/Pages/Get-GitHubRepositoryPagesBuild.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryPagesBuild')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$BuildId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; BuildId = 'build_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/pages/builds/{build_id}'
            OperationId = 'repos/get-pages-build'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
