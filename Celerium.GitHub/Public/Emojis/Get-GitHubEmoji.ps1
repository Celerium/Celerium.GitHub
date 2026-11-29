function Get-GitHubEmoji {
<#
    .SYNOPSIS
        Get emojis

    .DESCRIPTION
        The Get-GitHubEmoji cmdlet invokes the GET method of the /emojis endpoint (Get emojis)

        Lists all the emojis available to use on GitHub.

        Endpoint: GET /emojis
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubEmoji

        Invokes GET /emojis

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: emojis/get
        Category: emojis / emojis

    .LINK
        https://docs.github.com/rest/emojis/emojis?apiVersion=2026-03-10#get-emojis
        https://celerium.github.io/Celerium.GitHub/site/Emojis/Get-GitHubEmoji.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHEmoji')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/emojis'
            OperationId = 'emojis/get'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
