function Get-GitHubGist {
<#
    .SYNOPSIS
        Get a gist

    .DESCRIPTION
        The Get-GitHubGist cmdlet invokes the GET method of the /gists/{gist_id} endpoint (Get a gist)

        Gets a specified gist.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw markdown. This is the default if you do not pass any specific media type.

        Endpoint: GET /gists/{gist_id}
        API version: 2026-03-10

    .PARAMETER GistId
        The unique identifier of the gist.

        Path parameter [ gist_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubGist -GistId '<gist_id>'

        Invokes GET /gists/{gist_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: gists/get
        Category: gists / gists
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#get-a-gist
        https://celerium.github.io/Celerium.GitHub/site/Gists/Get-GitHubGist.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHGist')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$GistId,

        [string]$Accept
    )

    process {

        $PathMap = @{ GistId = 'gist_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/gists/{gist_id}'
            OperationId = 'gists/get'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
