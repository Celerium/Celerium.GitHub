function New-GitHubMarkdownRenderRaw {
<#
    .SYNOPSIS
        Render a Markdown document in raw mode

    .DESCRIPTION
        The New-GitHubMarkdownRenderRaw cmdlet invokes the POST method of the /markdown/raw endpoint (Render a Markdown document in raw mode)

        You must send Markdown as plain text (using a 'Content-Type' header of 'text/plain' or 'text/x-markdown') to this endpoint, rather than using JSON format. In raw mode, GitHub Flavored Markdown (https://github.github.com/gfm/) is not supported and Markdown will be rendered in plain format like a README.md file. Markdown content must be 400 KB or less.

        Endpoint: POST /markdown/raw
        API version: 2026-03-10

    .PARAMETER Body
        The request body as text (text/plain)

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubMarkdownRenderRaw

        Invokes POST /markdown/raw

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: markdown/render-raw
        Category: markdown / markdown

    .LINK
        https://docs.github.com/rest/markdown/markdown?apiVersion=2026-03-10#render-a-markdown-document-in-raw-mode
        https://celerium.github.io/Celerium.GitHub/site/Markdown/New-GitHubMarkdownRenderRaw.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewMarkdownRenderRaw')]
    param (
        [string]$Body,

        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/markdown/raw'
            OperationId = 'markdown/render-raw'
            ContentType = 'text/plain'
        }
        foreach ($PassThrough in 'Body', 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Render a Markdown document in raw mode')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
