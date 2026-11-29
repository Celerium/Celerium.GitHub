function Get-GitHubRepositoryLatestRelease {
<#
    .SYNOPSIS
        Get the latest release

    .DESCRIPTION
        The Get-GitHubRepositoryLatestRelease cmdlet invokes the GET method of the /repos/{owner}/{repo}/releases/latest endpoint (Get the latest release)

        View the latest published full release for the repository.

        The latest release is the most recent non-prerelease, non-draft release, sorted by the 'created_at' attribute. The 'created_at' attribute is the date of the commit used for the release, and not the date when the release was drafted or published.

        Endpoint: GET /repos/{owner}/{repo}/releases/latest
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
        Get-GitHubRepositoryLatestRelease -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/releases/latest

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-latest-release
        Category: releases / releases

    .LINK
        https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-the-latest-release
        https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryLatestRelease.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryLatestRelease')]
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
            Path        = '/repos/{owner}/{repo}/releases/latest'
            OperationId = 'repos/get-latest-release'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
