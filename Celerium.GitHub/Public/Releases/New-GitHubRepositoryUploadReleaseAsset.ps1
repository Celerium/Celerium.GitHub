function New-GitHubRepositoryUploadReleaseAsset {
<#
    .SYNOPSIS
        Upload a release asset

    .DESCRIPTION
        The New-GitHubRepositoryUploadReleaseAsset cmdlet invokes the POST method of the /repos/{owner}/{repo}/releases/{release_id}/assets endpoint (Upload a release asset)

        This endpoint makes use of a Hypermedia relation (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#hypermedia) to determine which URL to access. The endpoint you call to upload release assets is specific to your release. Use the 'upload_url' returned in
        the response of the Create a release endpoint (https://docs.github.com/rest/releases/releases#create-a-release) to upload a release asset.

        You need to use an HTTP client which supports SNI (http://en.wikipedia.org/wiki/Server_Name_Indication) to make calls to this endpoint.

        Most libraries will set the required 'Content-Length' header automatically. Use the required 'Content-Type' header to provide the media type of the asset. For a list of media types, see Media Types (https://www.iana.org/assignments/media-types/media-types.xhtml). For example:

        'application/zip'

        GitHub expects the asset data in its raw binary form, rather than JSON. You will send the raw binary content of the asset as the request body. Everything else about the endpoint is the same as the rest of the API. For example,
        you'll still need to pass your authentication to be able to upload an asset.

        When an upstream failure occurs, you will receive a '502 Bad Gateway' status. This may leave an empty asset with a state of 'starter'. It can be safely deleted.

        Notes:
        - GitHub renames asset filenames that have special characters, non-alphanumeric characters, and leading or trailing periods. The "List release assets (https://docs.github.com/rest/releases/assets#list-release-assets)"
        endpoint lists the renamed filenames. For more information and help, contact GitHub Support (https://support.github.com/contact?tags=dotcom-rest-api).
        - To find the 'release_id' query the 'GET /repos/{owner}/{repo}/releases/latest' endpoint (https://docs.github.com/rest/releases/releases#get-the-latest-release).
        - If you upload an asset with the same filename as another uploaded asset, you'll receive an error and must delete the old file before you can re-upload the new asset.

        Endpoint: POST /repos/{owner}/{repo}/releases/{release_id}/assets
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

    .PARAMETER Name
        The name value of the request

        Query parameter [ name ]

    .PARAMETER Label
        The label value of the request

        Query parameter [ label ]

    .PARAMETER InFile
        The path of the file whose content is uploaded as the request body

    .PARAMETER ContentType
        The media type of the uploaded file, for example application/zip
        Default value: application/octet-stream

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubRepositoryUploadReleaseAsset -Owner 'octocat' -Repo 'Hello-World' -ReleaseId 1 -Name '<name>' -InFile '.\file.zip'

        Invokes POST /repos/{owner}/{repo}/releases/{release_id}/assets

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/upload-release-asset
        Category: releases / assets
        Upload endpoint: sent to the uploads.github.com base uri

    .LINK
        https://docs.github.com/rest/releases/assets?apiVersion=2026-03-10#upload-a-release-asset
        https://celerium.github.io/Celerium.GitHub/site/Releases/New-GitHubRepositoryUploadReleaseAsset.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryUploadReleaseAsset')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ReleaseId,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Label,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$InFile,

        [string]$ContentType = 'application/octet-stream',

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; ReleaseId = 'release_id' }
        $QueryMap = @{ Name = 'name'; Label = 'label' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/releases/{release_id}/assets'
            OperationId = 'repos/upload-release-asset'
            PathParameters = $PathValues
            UseUploadUri = $true
            InFile = $InFile
            ContentType = $ContentType
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Upload a release asset')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
