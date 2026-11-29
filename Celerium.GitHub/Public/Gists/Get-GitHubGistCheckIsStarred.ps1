function Get-GitHubGistCheckIsStarred {
<#
    .SYNOPSIS
        Check if a gist is starred

    .DESCRIPTION
        The Get-GitHubGistCheckIsStarred cmdlet invokes the GET method of the /gists/{gist_id}/star endpoint (Check if a gist is starred)

        Endpoint: GET /gists/{gist_id}/star
        API version: 2026-03-10

    .PARAMETER GistId
        The unique identifier of the gist.

        Path parameter [ gist_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubGistCheckIsStarred -GistId '<gist_id>'

        Invokes GET /gists/{gist_id}/star

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: gists/check-is-starred
        Category: gists / gists
        Not enabled for GitHub Apps
        Boolean endpoint: returns $true for a 204 response & $false for a 404 response

    .LINK
        https://docs.github.com/rest/gists/gists?apiVersion=2026-03-10#check-if-a-gist-is-starred
        https://celerium.github.io/Celerium.GitHub/site/Gists/Get-GitHubGistCheckIsStarred.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHGistCheckIsStarred')]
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
            Path        = '/gists/{gist_id}/star'
            OperationId = 'gists/check-is-starred'
            PathParameters = $PathValues
            StatusCodeAsBoolean = $true
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
