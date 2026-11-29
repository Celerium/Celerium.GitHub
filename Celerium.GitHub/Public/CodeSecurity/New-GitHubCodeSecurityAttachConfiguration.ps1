function New-GitHubCodeSecurityAttachConfiguration {
<#
    .SYNOPSIS
        Attach a configuration to repositories

    .DESCRIPTION
        The New-GitHubCodeSecurityAttachConfiguration cmdlet invokes the POST method of the /orgs/{org}/code-security/configurations/{configuration_id}/attach endpoint (Attach a configuration to repositories)

        Attach a code security configuration to a set of repositories. If the repositories specified are already attached to a configuration, they will be re-attached to the provided configuration.

        If insufficient GHAS licenses are available to attach the configuration to a repository, only free features will be enabled.

        The authenticated user must be an administrator or security manager for the organization to use this endpoint.

        Directly applying an enterprise-enforced configuration also requires permission to manage the enterprise's code security settings. Without it, the request returns '403' and no repositories change.

        When applying a different configuration, repositories with active enterprise-enforced attachments are skipped unless the authenticated user can manage the enterprise's code security settings; the remaining repositories are updated. The request still returns '202' if every repository is skipped.

        OAuth app tokens and classic PATs require the 'write:org' scope. Directly applying an enterprise-enforced configuration also requires 'admin:enterprise' and is not supported by fine-grained PATs or GitHub App access tokens.

        Endpoint: POST /orgs/{org}/code-security/configurations/{configuration_id}/attach
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER ConfigurationId
        The unique identifier of the code security configuration.

        Path parameter [ configuration_id ]

    .PARAMETER Scope
        The type of repositories to attach the configuration to. 'selected' means the configuration will be attached to only the repositories specified by 'selected_repository_ids'

        Required unless -Body is used

        Allowed values:
        'all', 'all_without_configurations', 'public', 'private_or_internal', 'selected'

    .PARAMETER SelectedRepositoryIds
        An array of repository IDs to attach the configuration to. You can only provide a list of repository ids when the 'scope' is set to 'selected'.

        Body property [ selected_repository_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCodeSecurityAttachConfiguration -Org 'github' -ConfigurationId 1 -Scope 'all' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/code-security/configurations/{configuration_id}/attach

    .EXAMPLE
        New-GitHubCodeSecurityAttachConfiguration -Org 'github' -ConfigurationId 1 -Body @{ scope = 'all' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/attach-configuration
        Category: code-security / configurations

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#attach-a-configuration-to-repositories
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/New-GitHubCodeSecurityAttachConfiguration.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCodeSecurityAttachConfiguration')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ConfigurationId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('all', 'all_without_configurations', 'public', 'private_or_internal', 'selected')]
        [string]$Scope,

        [long[]]$SelectedRepositoryIds,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ConfigurationId = 'configuration_id' }
        $BodyMap = @{ Scope = 'scope'; SelectedRepositoryIds = 'selected_repository_ids' }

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
            Path        = '/orgs/{org}/code-security/configurations/{configuration_id}/attach'
            OperationId = 'code-security/attach-configuration'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Attach a configuration to repositories')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
