function Get-GitHubRepositoryDownloadZipballArchive {
<#
    .SYNOPSIS
        Download a repository archive (zip)

    .DESCRIPTION
        The Get-GitHubRepositoryDownloadZipballArchive cmdlet invokes the GET method of the /repos/{owner}/{repo}/zipball/{ref} endpoint (Download a repository archive (zip))

        Gets a redirect URL to download a zip archive for a repository. If you omit ':ref', the repository's default branch (usually
        'main') will be used. Please make sure your HTTP framework is configured to follow redirects or you will need to use
        the 'Location' header to make a second 'GET' request.
        [!NOTE]
        For private repositories, these links are temporary and expire after five minutes. If the repository is empty, you will receive a 404 when you follow the redirect.

        Endpoint: GET /repos/{owner}/{repo}/zipball/{ref}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Ref
        The ref value of the request

        Path parameter [ ref ]

    .PARAMETER OutFile
        The path of the file the downloaded content is saved to. A file info object is returned

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryDownloadZipballArchive -Owner 'octocat' -Repo 'Hello-World' -Ref '<ref>'

        Invokes GET /repos/{owner}/{repo}/zipball/{ref}

    .EXAMPLE
        Get-GitHubRepositoryDownloadZipballArchive -Owner 'octocat' -Repo 'Hello-World' -Ref '<ref>' -OutFile '.\download.bin'

        Saves the downloaded content to a file

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/download-zipball-archive
        Category: repos / contents

    .LINK
        https://docs.github.com/rest/repos/contents?apiVersion=2026-03-10#download-a-repository-archive-zip
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryDownloadZipballArchive.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryDownloadZipballArchive')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Ref,

        [string]$OutFile,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Ref = 'ref' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/zipball/{ref}'
            OperationId = 'repos/download-zipball-archive'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept', 'OutFile') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
