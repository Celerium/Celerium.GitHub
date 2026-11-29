function Get-GitHubMetaAllVersions {
<#
    .SYNOPSIS
        Get all API versions

    .DESCRIPTION
        The Get-GitHubMetaAllVersions cmdlet invokes the GET method of the /versions endpoint (Get all API versions)

        Get all supported GitHub API versions.

        Endpoint: GET /versions
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMetaAllVersions

        Invokes GET /versions

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: meta/get-all-versions
        Category: meta / meta

    .LINK
        https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-all-api-versions
        https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaAllVersions.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMetaAllVersions')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/versions'
            OperationId = 'meta/get-all-versions'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
