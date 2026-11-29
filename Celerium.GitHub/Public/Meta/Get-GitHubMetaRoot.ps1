function Get-GitHubMetaRoot {
<#
    .SYNOPSIS
        GitHub API Root

    .DESCRIPTION
        The Get-GitHubMetaRoot cmdlet invokes the GET method of the / endpoint (GitHub API Root)

        Get Hypermedia links to resources accessible in GitHub's REST API

        Endpoint: GET /
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMetaRoot

        Invokes GET /

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: meta/root
        Category: meta / meta

    .LINK
        https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#github-api-root
        https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaRoot.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMetaRoot')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/'
            OperationId = 'meta/root'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
