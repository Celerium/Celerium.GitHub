function Get-GitHubActionsDownloadArtifact {
<#
    .SYNOPSIS
        Download an artifact

    .DESCRIPTION
        The Get-GitHubActionsDownloadArtifact cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/artifacts/{artifact_id}/{archive_format} endpoint (Download an artifact)

        Gets a redirect URL to download an archive for a repository. This URL expires after 1 minute. Look for 'Location:' in
        the response header to find the URL for the download. The ':archive_format' must be 'zip'.

        OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/actions/artifacts/{artifact_id}/{archive_format}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER ArtifactId
        The unique identifier of the artifact.

        Path parameter [ artifact_id ]

    .PARAMETER ArchiveFormat
        The archive_format value of the request

        Path parameter [ archive_format ]

    .PARAMETER OutFile
        The path of the file the downloaded content is saved to. A file info object is returned

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsDownloadArtifact -Owner 'octocat' -Repo 'Hello-World' -ArtifactId 1 -ArchiveFormat '<archive_format>'

        Invokes GET /repos/{owner}/{repo}/actions/artifacts/{artifact_id}/{archive_format}

    .EXAMPLE
        Get-GitHubActionsDownloadArtifact -Owner 'octocat' -Repo 'Hello-World' -ArtifactId 1 -ArchiveFormat '<archive_format>' -OutFile '.\download.bin'

        Saves the downloaded content to a file

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/download-artifact
        Category: actions / artifacts

    .LINK
        https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#download-an-artifact
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsDownloadArtifact.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsDownloadArtifact')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ArtifactId,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$ArchiveFormat,

        [string]$OutFile,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; ArtifactId = 'artifact_id'; ArchiveFormat = 'archive_format' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/artifacts/{artifact_id}/{archive_format}'
            OperationId = 'actions/download-artifact'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept', 'OutFile') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
