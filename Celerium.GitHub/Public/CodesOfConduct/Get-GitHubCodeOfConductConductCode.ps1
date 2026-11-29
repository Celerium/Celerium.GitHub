function Get-GitHubCodeOfConductConductCode {
<#
    .SYNOPSIS
        Get a code of conduct

    .DESCRIPTION
        The Get-GitHubCodeOfConductConductCode cmdlet invokes the GET method of the /codes_of_conduct/{key} endpoint (Get a code of conduct)

        Returns information about the specified GitHub code of conduct.

        Endpoint: GET /codes_of_conduct/{key}
        API version: 2026-03-10

    .PARAMETER Key
        The key value of the request

        Path parameter [ key ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeOfConductConductCode -Key '<key>'

        Invokes GET /codes_of_conduct/{key}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codes-of-conduct/get-conduct-code
        Category: codes-of-conduct / codes-of-conduct

    .LINK
        https://docs.github.com/rest/codes-of-conduct/codes-of-conduct?apiVersion=2026-03-10#get-a-code-of-conduct
        https://celerium.github.io/Celerium.GitHub/site/CodesOfConduct/Get-GitHubCodeOfConductConductCode.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeOfConductConductCode')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Key,

        [string]$Accept
    )

    process {

        $PathMap = @{ Key = 'key' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/codes_of_conduct/{key}'
            OperationId = 'codes-of-conduct/get-conduct-code'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
