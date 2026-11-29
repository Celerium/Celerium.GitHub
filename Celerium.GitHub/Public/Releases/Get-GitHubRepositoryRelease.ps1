function Get-GitHubRepositoryRelease {
<#
    .SYNOPSIS
        Get a release

    .DESCRIPTION
        The Get-GitHubRepositoryRelease cmdlet invokes the GET method of the /repos/{owner}/{repo}/releases/{release_id} endpoint (Get a release)

        Gets a public release with the specified release ID.
        [!NOTE]
        This returns an 'upload_url' key corresponding to the endpoint for uploading release assets. This key is a hypermedia resource. For more information, see "Getting started with the REST API (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#hypermedia)."

        Endpoint: GET /repos/{owner}/{repo}/releases/{release_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER ReleaseId
        The unique identifier of the release.

        Path parameter [ release_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryRelease -Owner 'octocat' -Repo 'Hello-World' -ReleaseId 1

        Invokes GET /repos/{owner}/{repo}/releases/{release_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-release
        Category: releases / releases

    .LINK
        https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release
        https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryRelease.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryRelease')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ReleaseId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; ReleaseId = 'release_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/releases/{release_id}'
            OperationId = 'repos/get-release'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
