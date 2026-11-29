function Set-GitHubCodeSecurityConfigurationAsDefaultForEnterprise {
<#
    .SYNOPSIS
        Set a code security configuration as a default for an enterprise

    .DESCRIPTION
        The Set-GitHubCodeSecurityConfigurationAsDefaultForEnterprise cmdlet invokes the PUT method of the /enterprises/{enterprise}/code-security/configurations/{configuration_id}/defaults endpoint (Set a code security configuration as a default for an enterprise)

        Sets a code security configuration as a default to be applied to new repositories in your enterprise.

        This configuration will be applied by default to the matching repository type when created, but only for organizations within the enterprise that do not already have a default code security configuration set.

        The authenticated user must be an administrator for the enterprise to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

        Endpoint: PUT /enterprises/{enterprise}/code-security/configurations/{configuration_id}/defaults
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER ConfigurationId
        The unique identifier of the code security configuration.

        Path parameter [ configuration_id ]

    .PARAMETER DefaultForNewRepos
        Specify which types of repository this security configuration should be applied to by default.

        Body property [ default_for_new_repos ]

        Allowed values:
        'all', 'none', 'private_and_internal', 'public'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCodeSecurityConfigurationAsDefaultForEnterprise -Enterprise '<enterprise>' -ConfigurationId 1

        Invokes PUT /enterprises/{enterprise}/code-security/configurations/{configuration_id}/defaults

    .EXAMPLE
        Set-GitHubCodeSecurityConfigurationAsDefaultForEnterprise -Enterprise '<enterprise>' -ConfigurationId 1 -Body @{ default_for_new_repos = 'all' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/set-configuration-as-default-for-enterprise
        Category: code-security / configurations

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#set-a-code-security-configuration-as-a-default-for-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Set-GitHubCodeSecurityConfigurationAsDefaultForEnterprise.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodeSecurityConfigurationAsDefaultForEnterprise')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ConfigurationId,

        [ValidateSet('all', 'none', 'private_and_internal', 'public')]
        [string]$DefaultForNewRepos,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise'; ConfigurationId = 'configuration_id' }
        $BodyMap = @{ DefaultForNewRepos = 'default_for_new_repos' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/enterprises/{enterprise}/code-security/configurations/{configuration_id}/defaults'
            OperationId = 'code-security/set-configuration-as-default-for-enterprise'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set a code security configuration as a default for an enterprise')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
