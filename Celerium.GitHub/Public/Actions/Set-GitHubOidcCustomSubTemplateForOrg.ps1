function Set-GitHubOidcCustomSubTemplateForOrg {
<#
    .SYNOPSIS
        Set the customization template for an OIDC subject claim for an organization

    .DESCRIPTION
        The Set-GitHubOidcCustomSubTemplateForOrg cmdlet invokes the PUT method of the /orgs/{org}/actions/oidc/customization/sub endpoint (Set the customization template for an OIDC subject claim for an organization)

        Creates or updates the customization template for an OpenID Connect (OIDC) subject claim.

        OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/actions/oidc/customization/sub
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER IncludeClaimKeys
        Array of unique strings. Each claim key can only contain alphanumeric characters and underscores.

        Body property [ include_claim_keys ]

    .PARAMETER UseImmutableSubject
        Whether to opt in to the immutable OIDC subject claim format for the organization. When 'true', new OIDC tokens will use a stable, repository-ID-based 'sub' claim instead of the name-based format.

        Body property [ use_immutable_subject ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubOidcCustomSubTemplateForOrg -Org 'github'

        Invokes PUT /orgs/{org}/actions/oidc/customization/sub

    .EXAMPLE
        Set-GitHubOidcCustomSubTemplateForOrg -Org 'github' -Body @{ include_claim_keys = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: oidc/update-oidc-custom-sub-template-for-org
        Category: actions / oidc

    .LINK
        https://docs.github.com/rest/actions/oidc?apiVersion=2026-03-10#set-the-customization-template-for-an-oidc-subject-claim-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubOidcCustomSubTemplateForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetOidcCustomSubTemplateForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string[]]$IncludeClaimKeys,

        [switch]$UseImmutableSubject,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ IncludeClaimKeys = 'include_claim_keys'; UseImmutableSubject = 'use_immutable_subject' }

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
            Path        = '/orgs/{org}/actions/oidc/customization/sub'
            OperationId = 'oidc/update-oidc-custom-sub-template-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set the customization template for an OIDC subject claim for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
