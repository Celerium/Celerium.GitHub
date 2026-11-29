function New-GitHubCodeSecurityAttachEnterpriseConfiguration {
<#
    .SYNOPSIS
        Attach an enterprise configuration to repositories

    .DESCRIPTION
        The New-GitHubCodeSecurityAttachEnterpriseConfiguration cmdlet invokes the POST method of the /enterprises/{enterprise}/code-security/configurations/{configuration_id}/attach endpoint (Attach an enterprise configuration to repositories)

        Attaches an enterprise code security configuration to repositories. If the repositories specified are already attached to a configuration, they will be re-attached to the provided configuration.

        If insufficient GHAS licenses are available to attach the configuration to a repository, only free features will be enabled.

        The authenticated user must be an administrator for the enterprise to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

        Endpoint: POST /enterprises/{enterprise}/code-security/configurations/{configuration_id}/attach
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER ConfigurationId
        The unique identifier of the code security configuration.

        Path parameter [ configuration_id ]

    .PARAMETER Scope
        The type of repositories to attach the configuration to.

        Required unless -Body is used

        Allowed values:
        'all', 'all_without_configurations'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCodeSecurityAttachEnterpriseConfiguration -Enterprise '<enterprise>' -ConfigurationId 1 -Scope 'all' -Body @{ key = 'value' }

        Invokes POST /enterprises/{enterprise}/code-security/configurations/{configuration_id}/attach

    .EXAMPLE
        New-GitHubCodeSecurityAttachEnterpriseConfiguration -Enterprise '<enterprise>' -ConfigurationId 1 -Body @{ scope = 'all' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/attach-enterprise-configuration
        Category: code-security / configurations

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#attach-an-enterprise-configuration-to-repositories
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/New-GitHubCodeSecurityAttachEnterpriseConfiguration.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCodeSecurityAttachEnterpriseConfiguration')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ConfigurationId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('all', 'all_without_configurations')]
        [string]$Scope,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise'; ConfigurationId = 'configuration_id' }
        $BodyMap = @{ Scope = 'scope' }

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
            Method      = 'POST'
            Path        = '/enterprises/{enterprise}/code-security/configurations/{configuration_id}/attach'
            OperationId = 'code-security/attach-enterprise-configuration'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Attach an enterprise configuration to repositories')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
