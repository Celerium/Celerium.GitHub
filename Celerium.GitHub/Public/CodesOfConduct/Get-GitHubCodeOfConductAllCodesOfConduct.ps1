function Get-GitHubCodeOfConductAllCodesOfConduct {
<#
    .SYNOPSIS
        Get all codes of conduct

    .DESCRIPTION
        The Get-GitHubCodeOfConductAllCodesOfConduct cmdlet invokes the GET method of the /codes_of_conduct endpoint (Get all codes of conduct)

        Returns array of all GitHub's codes of conduct.

        Endpoint: GET /codes_of_conduct
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeOfConductAllCodesOfConduct

        Invokes GET /codes_of_conduct

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codes-of-conduct/get-all-codes-of-conduct
        Category: codes-of-conduct / codes-of-conduct

    .LINK
        https://docs.github.com/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10#get-all-codes-of-conduct
        https://celerium.github.io/Celerium.GitHub/site/CodesOfConduct/Get-GitHubCodeOfConductAllCodesOfConduct.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeOfConductAllCodesOfConduct')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/codes_of_conduct'
            OperationId = 'codes-of-conduct/get-all-codes-of-conduct'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
