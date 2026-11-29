function Get-GitHubGitBlob {
<#
    .SYNOPSIS
        Get a blob

    .DESCRIPTION
        The Get-GitHubGitBlob cmdlet invokes the GET method of the /repos/{owner}/{repo}/git/blobs/{file_sha} endpoint (Get a blob)

        The 'content' in the response will always be Base64 encoded.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw blob data.
        - 'application/vnd.github+json': Returns a JSON representation of the blob with 'content' as a base64 encoded string. This is the default if no media type is specified.

        Note This endpoint supports blobs up to 100 megabytes in size.

        Endpoint: GET /repos/{owner}/{repo}/git/blobs/{file_sha}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER FileSha
        The file_sha value of the request

        Path parameter [ file_sha ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubGitBlob -Owner 'octocat' -Repo 'Hello-World' -FileSha '<file_sha>'

        Invokes GET /repos/{owner}/{repo}/git/blobs/{file_sha}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: git/get-blob
        Category: git / blobs

    .LINK
        https://docs.github.com/rest/git/blobs?apiVersion=2026-03-10#get-a-blob
        https://celerium.github.io/Celerium.GitHub/site/Git/Get-GitHubGitBlob.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHGitBlob')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$FileSha,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; FileSha = 'file_sha' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/git/blobs/{file_sha}'
            OperationId = 'git/get-blob'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
