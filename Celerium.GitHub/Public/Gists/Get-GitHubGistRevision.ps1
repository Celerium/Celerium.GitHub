function Get-GitHubGistRevision {
<#
    .SYNOPSIS
        Get a gist revision

    .DESCRIPTION
        The Get-GitHubGistRevision cmdlet invokes the GET method of the /gists/{gist_id}/{sha} endpoint (Get a gist revision)

        Gets a specified gist revision.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw markdown. This is the default if you do not pass any specific media type.

        Endpoint: GET /gists/{gist_id}/{sha}
        API version: 2026-03-10

    .PARAMETER GistId
        The unique identifier of the gist.

        Path parameter [ gist_id ]

    .PARAMETER Sha
        The sha value of the request

        Path parameter [ sha ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubGistRevision -GistId '<gist_id>' -Sha '<sha>'

        Invokes GET /gists/{gist_id}/{sha}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: gists/get-revision
        Category: gists / gists
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#get-a-gist-revision
        https://celerium.github.io/Celerium.GitHub/site/Gists/Get-GitHubGistRevision.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHGistRevision')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$GistId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Sha,

        [string]$Accept
    )

    process {

        $PathMap = @{ GistId = 'gist_id'; Sha = 'sha' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/gists/{gist_id}/{sha}'
            OperationId = 'gists/get-revision'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
