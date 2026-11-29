function Remove-GitHubCodeSecurityConfigurationForEnterprise {
<#
    .SYNOPSIS
        Delete a code security configuration for an enterprise

    .DESCRIPTION
        The Remove-GitHubCodeSecurityConfigurationForEnterprise cmdlet invokes the DELETE method of the /enterprises/{enterprise}/code-security/configurations/{configuration_id} endpoint (Delete a code security configuration for an enterprise)

        Deletes a code security configuration from an enterprise.
        Repositories attached to the configuration will retain their settings but will no longer be associated with
        the configuration.

        The authenticated user must be an administrator for the enterprise to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

        Endpoint: DELETE /enterprises/{enterprise}/code-security/configurations/{configuration_id}
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER ConfigurationId
        The unique identifier of the code security configuration.

        Path parameter [ configuration_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubCodeSecurityConfigurationForEnterprise -Enterprise '<enterprise>' -ConfigurationId 1

        Invokes DELETE /enterprises/{enterprise}/code-security/configurations/{configuration_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/delete-configuration-for-enterprise
        Category: code-security / configurations
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#delete-a-code-security-configuration-for-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Remove-GitHubCodeSecurityConfigurationForEnterprise.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCodeSecurityConfigurationForEnterprise')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ConfigurationId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise'; ConfigurationId = 'configuration_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/enterprises/{enterprise}/code-security/configurations/{configuration_id}'
            OperationId = 'code-security/delete-configuration-for-enterprise'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a code security configuration for an enterprise')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
