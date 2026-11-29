function Get-GitHubMetaZen {
<#
    .SYNOPSIS
        Get the Zen of GitHub

    .DESCRIPTION
        The Get-GitHubMetaZen cmdlet invokes the GET method of the /zen endpoint (Get the Zen of GitHub)

        Get a random sentence from the Zen of GitHub

        Endpoint: GET /zen
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMetaZen

        Invokes GET /zen

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: meta/get-zen
        Category: meta / meta

    .LINK
        https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-the-zen-of-github
        https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaZen.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMetaZen')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/zen'
            OperationId = 'meta/get-zen'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
