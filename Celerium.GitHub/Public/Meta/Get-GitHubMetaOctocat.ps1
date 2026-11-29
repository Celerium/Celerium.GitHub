function Get-GitHubMetaOctocat {
<#
    .SYNOPSIS
        Get Octocat

    .DESCRIPTION
        The Get-GitHubMetaOctocat cmdlet invokes the GET method of the /octocat endpoint (Get Octocat)

        Get the octocat as ASCII art

        Endpoint: GET /octocat
        API version: 2026-03-10

    .PARAMETER S
        The words to show in Octocat's speech bubble

        Query parameter [ s ]

    .PARAMETER OutFile
        The path of the file the downloaded content is saved to. A file info object is returned

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubMetaOctocat

        Invokes GET /octocat

    .EXAMPLE
        Get-GitHubMetaOctocat -OutFile '.\download.bin'

        Saves the downloaded content to a file

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: meta/get-octocat
        Category: meta / meta

    .LINK
        https://docs.github.com/rest/meta/meta?apiVersion=2026-03-10#get-octocat
        https://celerium.github.io/Celerium.GitHub/site/Meta/Get-GitHubMetaOctocat.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHMetaOctocat')]
    param (
        [string]$S,

        [string]$OutFile,

        [string]$Accept
    )

    process {

        $QueryMap = @{ S = 's' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/octocat'
            OperationId = 'meta/get-octocat'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'OutFile') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
