function New-GitHubOrganizationEnableOrDisableSecurityProductOnAllOrgRepos {
<#
    .SYNOPSIS
        Enable or disable a security feature for an organization

    .DESCRIPTION
        The New-GitHubOrganizationEnableOrDisableSecurityProductOnAllOrgRepos cmdlet invokes the POST method of the /orgs/{org}/{security_product}/{enablement} endpoint (Enable or disable a security feature for an organization)

        [!WARNING]
        Closing down notice: The ability to enable or disable a security feature for all eligible repositories in an organization is closing down. Please use code security configurations (https://docs.github.com/rest/code-security/configurations) instead. For more information, see the changelog (https://github.blog/changelog/2024-07-22-deprecation-of-api-endpoint-to-enable-or-disable-a-security-feature-for-an-organization/).

        Enables or disables the specified security feature for all eligible repositories in an organization. For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."

        The authenticated user must be an organization owner or be member of a team with the security manager role to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org', 'write:org', or 'repo' scopes to use this endpoint.

        Endpoint: POST /orgs/{org}/{security_product}/{enablement}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SecurityProduct
        The security feature to enable or disable.

        Path parameter [ security_product ]

        Allowed values:
        'dependency_graph', 'dependabot_alerts', 'dependabot_security_updates', 'advanced_security', 'code_scanning_default_setup', 'secret_scanning', 'secret_scanning_push_protection'

    .PARAMETER Enablement
        The action to take.

        'enable_all' means to enable the specified security feature for all repositories in the organization.
        'disable_all' means to disable the specified security feature for all repositories in the organization.

        Path parameter [ enablement ]

        Allowed values:
        'enable_all', 'disable_all'

    .PARAMETER QuerySuite
        CodeQL query suite to be used. If you specify the 'query_suite' parameter, the default setup will be configured with this query suite only on all repositories that didn't have default setup already configured. It will not change the query suite on repositories that already have default setup configured.
        If you don't specify any 'query_suite' in your request, the preferred query suite of the organization will be applied.

        Body property [ query_suite ]

        Allowed values:
        'default', 'extended'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubOrganizationEnableOrDisableSecurityProductOnAllOrgRepos -Org 'github' -SecurityProduct 'dependency_graph' -Enablement 'enable_all'

        Invokes POST /orgs/{org}/{security_product}/{enablement}

    .EXAMPLE
        New-GitHubOrganizationEnableOrDisableSecurityProductOnAllOrgRepos -Org 'github' -SecurityProduct 'dependency_graph' -Enablement 'enable_all' -Body @{ query_suite = 'default' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/enable-or-disable-security-product-on-all-org-repos
        Category: orgs / orgs
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#enable-or-disable-a-security-feature-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationEnableOrDisableSecurityProductOnAllOrgRepos.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewOrganizationEnableOrDisableSecurityProductOnAllOrgRepos')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateSet('dependency_graph', 'dependabot_alerts', 'dependabot_security_updates', 'advanced_security', 'code_scanning_default_setup', 'secret_scanning', 'secret_scanning_push_protection')]
        [string]$SecurityProduct,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateSet('enable_all', 'disable_all')]
        [string]$Enablement,

        [ValidateSet('default', 'extended')]
        [string]$QuerySuite,

        [object]$Body,

        [string]$Accept
    )

    process {

        Write-Warning 'The POST /orgs/{org}/{security_product}/{enablement} endpoint is deprecated by GitHub'

        $PathMap = @{ Org = 'org'; SecurityProduct = 'security_product'; Enablement = 'enablement' }
        $BodyMap = @{ QuerySuite = 'query_suite' }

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
            Path        = '/orgs/{org}/{security_product}/{enablement}'
            OperationId = 'orgs/enable-or-disable-security-product-on-all-org-repos'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Enable or disable a security feature for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
