function Get-GitHubRepositoryReleaseAsset {
<#
    .SYNOPSIS
        Get a release asset

    .DESCRIPTION
        The Get-GitHubRepositoryReleaseAsset cmdlet invokes the GET method of the /repos/{owner}/{repo}/releases/assets/{asset_id} endpoint (Get a release asset)

        To download the asset's binary content:

        - If within a browser, fetch the location specified in the 'browser_download_url' key provided in the response.
        - Alternatively, set the 'Accept' header of the request to
        'application/octet-stream' (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types).
        The API will either redirect the client to the location, or stream it directly if possible.
        API clients should handle both a '200' or '302' response.

        Endpoint: GET /repos/{owner}/{repo}/releases/assets/{asset_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER AssetId
        The unique identifier of the asset.

        Path parameter [ asset_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryReleaseAsset -Owner 'octocat' -Repo 'Hello-World' -AssetId 1

        Invokes GET /repos/{owner}/{repo}/releases/assets/{asset_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-release-asset
        Category: releases / assets

    .LINK
        https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#get-a-release-asset
        https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryReleaseAsset.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryReleaseAsset')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$AssetId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; AssetId = 'asset_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/releases/assets/{asset_id}'
            OperationId = 'repos/get-release-asset'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
