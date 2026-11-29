function Get-GitHubCodeSecuritySingleConfigurationForEnterprise {
<#
    .SYNOPSIS
        Retrieve a code security configuration of an enterprise

    .DESCRIPTION
        The Get-GitHubCodeSecuritySingleConfigurationForEnterprise cmdlet invokes the GET method of the /enterprises/{enterprise}/code-security/configurations/{configuration_id} endpoint (Retrieve a code security configuration of an enterprise)

        Gets a code security configuration available in an enterprise.

        The authenticated user must be an administrator of the enterprise in order to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'read:enterprise' scope to use this endpoint.

        Endpoint: GET /enterprises/{enterprise}/code-security/configurations/{configuration_id}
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
        Get-GitHubCodeSecuritySingleConfigurationForEnterprise -Enterprise '<enterprise>' -ConfigurationId 1

        Invokes GET /enterprises/{enterprise}/code-security/configurations/{configuration_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/get-single-configuration-for-enterprise
        Category: code-security / configurations
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#retrieve-a-code-security-configuration-of-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecuritySingleConfigurationForEnterprise.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeSecuritySingleConfigurationForEnterprise')]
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
            Method      = 'GET'
            Path        = '/enterprises/{enterprise}/code-security/configurations/{configuration_id}'
            OperationId = 'code-security/get-single-configuration-for-enterprise'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
