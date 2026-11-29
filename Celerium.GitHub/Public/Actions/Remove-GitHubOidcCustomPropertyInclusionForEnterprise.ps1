function Remove-GitHubOidcCustomPropertyInclusionForEnterprise {
<#
    .SYNOPSIS
        Delete an OIDC custom property inclusion for an enterprise

    .DESCRIPTION
        The Remove-GitHubOidcCustomPropertyInclusionForEnterprise cmdlet invokes the DELETE method of the /enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name} endpoint (Delete an OIDC custom property inclusion for an enterprise)

        Removes a repository custom property from being included in the OIDC token for repository actions in an enterprise.

        OAuth app tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

        Endpoint: DELETE /enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name}
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER CustomPropertyName
        The name of the custom property to remove from OIDC token inclusion

        Path parameter [ custom_property_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubOidcCustomPropertyInclusionForEnterprise -Enterprise '<enterprise>' -CustomPropertyName '<custom_property_name>'

        Invokes DELETE /enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: oidc/delete-oidc-custom-property-inclusion-for-enterprise
        Category: actions / oidc
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#delete-an-oidc-custom-property-inclusion-for-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubOidcCustomPropertyInclusionForEnterprise.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveOidcCustomPropertyInclusionForEnterprise')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$CustomPropertyName,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise'; CustomPropertyName = 'custom_property_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/enterprises/{enterprise}/actions/oidc/customization/properties/repo/{custom_property_name}'
            OperationId = 'oidc/delete-oidc-custom-property-inclusion-for-enterprise'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an OIDC custom property inclusion for an enterprise')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
