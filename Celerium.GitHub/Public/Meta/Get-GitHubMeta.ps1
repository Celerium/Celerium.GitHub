function Get-GitHubMeta {
<#
    .SYNOPSIS
        Get GitHub meta information

    .DESCRIPTION
        The Get-GitHubMeta cmdlet invokes the GET method of the /meta endpoint (Get GitHub meta information)

        Returns meta information about GitHub, including a list of GitHub's IP addresses. For more information, see "About GitHub's IP addresses (https://docs.github.com/articles/about-github-s-ip-addresses/)."

        The API's response also includes a list of GitHub's domain names, and the public keys used by GitHub to sign commits made through the web UI.

        The values shown in the documentation's response are example values. You must always query the API directly to get the latest values.
        [!NOTE]
        This endpoint returns both IPv4 and IPv6 addresses. However, not all features support IPv6. You should refer to the specific documentation for each feature to determine if IPv6 is supported.

        Endpoint: GET /meta
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMeta

        Invokes GET /meta

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: meta/get
        Category: meta / meta

    .LINK
        https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-apiname-meta-information
        https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMeta.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMeta')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/meta'
            OperationId = 'meta/get'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
