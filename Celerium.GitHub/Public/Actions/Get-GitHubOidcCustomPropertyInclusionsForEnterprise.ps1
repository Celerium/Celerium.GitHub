function Get-GitHubOidcCustomPropertyInclusionsForEnterprise {
<#
    .SYNOPSIS
        List OIDC custom property inclusions for an enterprise

    .DESCRIPTION
        The Get-GitHubOidcCustomPropertyInclusionsForEnterprise cmdlet invokes the GET method of the /enterprises/{enterprise}/actions/oidc/customization/properties/repo endpoint (List OIDC custom property inclusions for an enterprise)

        Lists the repository custom properties that are included in the OIDC token for repository actions in an enterprise.

        OAuth app tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

        Endpoint: GET /enterprises/{enterprise}/actions/oidc/customization/properties/repo
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOidcCustomPropertyInclusionsForEnterprise -Enterprise '<enterprise>'

        Invokes GET /enterprises/{enterprise}/actions/oidc/customization/properties/repo

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: oidc/list-oidc-custom-property-inclusions-for-enterprise
        Category: actions / oidc
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#list-oidc-custom-property-inclusions-for-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubOidcCustomPropertyInclusionsForEnterprise.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOidcCustomPropertyInclusionsForEnterprise')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/enterprises/{enterprise}/actions/oidc/customization/properties/repo'
            OperationId = 'oidc/list-oidc-custom-property-inclusions-for-enterprise'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
