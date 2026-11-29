function Remove-GitHubPrivateRegistryOrgPrivateRegistry {
<#
    .SYNOPSIS
        Delete a private registry for an organization

    .DESCRIPTION
        The Remove-GitHubPrivateRegistryOrgPrivateRegistry cmdlet invokes the DELETE method of the /orgs/{org}/private-registries/{secret_name} endpoint (Delete a private registry for an organization)

        Delete a private registry configuration at the organization-level.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/private-registries/{secret_name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SecretName
        The name of the secret.

        Path parameter [ secret_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubPrivateRegistryOrgPrivateRegistry -Org 'github' -SecretName '<secret_name>'

        Invokes DELETE /orgs/{org}/private-registries/{secret_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: private-registries/delete-org-private-registry
        Category: private-registries / organization-configurations

    .LINK
        https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#delete-a-private-registry-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/PrivateRegistries/Remove-GitHubPrivateRegistryOrgPrivateRegistry.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretName')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemovePrivateRegistryOrgPrivateRegistry')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SecretName,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SecretName = 'secret_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/private-registries/{secret_name}'
            OperationId = 'private-registries/delete-org-private-registry'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a private registry for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
