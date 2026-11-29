function Remove-GitHubCodeSecurityDetachConfiguration {
<#
    .SYNOPSIS
        Detach configurations from repositories

    .DESCRIPTION
        The Remove-GitHubCodeSecurityDetachConfiguration cmdlet invokes the DELETE method of the /orgs/{org}/code-security/configurations/detach endpoint (Detach configurations from repositories)

        Detach code security configuration(s) from a set of repositories.
        Repositories will retain their settings but will no longer be associated with the configuration.

        The authenticated user must be an administrator or security manager for the organization to use this endpoint.

        Repositories with active enterprise-enforced attachments are skipped unless the authenticated user can manage the enterprise's code security settings; the rest are detached. Inactive enterprise-enforced attachments, such as failed attachments, are detached. The request still returns '204' if every repository is skipped.

        OAuth app tokens and classic PATs require the 'write:org' scope. Managing enterprise-enforced configurations also requires 'admin:enterprise' and is not supported by fine-grained PATs or GitHub App access tokens.

        Endpoint: DELETE /orgs/{org}/code-security/configurations/detach
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SelectedRepositoryIds
        An array of repository IDs to detach from configurations. Up to 250 IDs can be provided.

        Required unless -Body is used

        Body property [ selected_repository_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubCodeSecurityDetachConfiguration -Org 'github' -SelectedRepositoryIds 1, 2 -Body @{ key = 'value' }

        Invokes DELETE /orgs/{org}/code-security/configurations/detach

    .EXAMPLE
        Remove-GitHubCodeSecurityDetachConfiguration -Org 'github' -Body @{ selected_repository_ids = 1, 2 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/detach-configuration
        Category: code-security / configurations

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#detach-configurations-from-repositories
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Remove-GitHubCodeSecurityDetachConfiguration.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCodeSecurityDetachConfiguration')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [long[]]$SelectedRepositoryIds,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ SelectedRepositoryIds = 'selected_repository_ids' }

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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/code-security/configurations/detach'
            OperationId = 'code-security/detach-configuration'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Detach configurations from repositories')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
