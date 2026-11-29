function Set-GitHubCodeSecurityConfigurationAsDefault {
<#
    .SYNOPSIS
        Set a code security configuration as a default for an organization

    .DESCRIPTION
        The Set-GitHubCodeSecurityConfigurationAsDefault cmdlet invokes the PUT method of the /orgs/{org}/code-security/configurations/{configuration_id}/defaults endpoint (Set a code security configuration as a default for an organization)

        Sets a code security configuration as a default to be applied to new repositories in your organization.

        This configuration will be applied to the matching repository type (all, none, public, private and internal) by default when they are created.

        The authenticated user must be an administrator or security manager for the organization to use this endpoint. Setting an enterprise-enforced configuration as the default also requires permission to manage the enterprise's code security settings.

        A default set with this endpoint is an organization default, even if the configuration is owned or enforced by the enterprise. An enterprise-enforced configuration set as an enterprise-level default for the same repository visibility takes precedence.

        OAuth app tokens and classic PATs require the 'write:org' scope; setting an enterprise-enforced configuration as the default also requires 'admin:enterprise'. Fine-grained PATs and GitHub App access tokens cannot perform that action.

        Endpoint: PUT /orgs/{org}/code-security/configurations/{configuration_id}/defaults
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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
        Set-GitHubCodeSecurityConfigurationAsDefault -Org 'github' -ConfigurationId 1

        Invokes PUT /orgs/{org}/code-security/configurations/{configuration_id}/defaults

    .EXAMPLE
        Set-GitHubCodeSecurityConfigurationAsDefault -Org 'github' -ConfigurationId 1 -Body @{ default_for_new_repos = 'all' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/set-configuration-as-default
        Category: code-security / configurations

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#set-a-code-security-configuration-as-a-default-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Set-GitHubCodeSecurityConfigurationAsDefault.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodeSecurityConfigurationAsDefault')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ConfigurationId,

        [ValidateSet('all', 'none', 'private_and_internal', 'public')]
        [string]$DefaultForNewRepos,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ConfigurationId = 'configuration_id' }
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
            Path        = '/orgs/{org}/code-security/configurations/{configuration_id}/defaults'
            OperationId = 'code-security/set-configuration-as-default'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set a code security configuration as a default for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
