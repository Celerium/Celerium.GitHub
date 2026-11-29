function Get-GitHubSecurityAdvisoryGlobalAdvisory {
<#
    .SYNOPSIS
        Get a global security advisory

    .DESCRIPTION
        The Get-GitHubSecurityAdvisoryGlobalAdvisory cmdlet invokes the GET method of the /advisories/{ghsa_id} endpoint (Get a global security advisory)

        Gets a global security advisory using its GitHub Security Advisory (GHSA) identifier.

        Endpoint: GET /advisories/{ghsa_id}
        API version: 2026-03-10

    .PARAMETER GhsaId
        The GHSA (GitHub Security Advisory) identifier of the advisory.

        Path parameter [ ghsa_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecurityAdvisoryGlobalAdvisory -GhsaId '<ghsa_id>'

        Invokes GET /advisories/{ghsa_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/get-global-advisory
        Category: security-advisories / global-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/global-advisories?apiVersion=2026-03-10#get-a-global-security-advisory
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryGlobalAdvisory.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecurityAdvisoryGlobalAdvisory')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$GhsaId,

        [string]$Accept
    )

    process {

        $PathMap = @{ GhsaId = 'ghsa_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/advisories/{ghsa_id}'
            OperationId = 'security-advisories/get-global-advisory'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
