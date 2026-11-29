function Set-GitHubSecretScanningOrgPatternConfigs {
<#
    .SYNOPSIS
        Update organization pattern configurations

    .DESCRIPTION
        The Set-GitHubSecretScanningOrgPatternConfigs cmdlet invokes the PATCH method of the /orgs/{org}/secret-scanning/pattern-configurations endpoint (Update organization pattern configurations)

        Updates the secret scanning pattern configurations for an organization.

        Personal access tokens (classic) need the 'write:org' scope to use this endpoint.

        Endpoint: PATCH /orgs/{org}/secret-scanning/pattern-configurations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PatternConfigVersion
        The version of the entity. This is used to confirm you're updating the current version of the entity and mitigate unintentionally overriding someone else's update.

        Body property [ pattern_config_version ]

    .PARAMETER ProviderPatternSettings
        Pattern settings for provider patterns.

        Body property [ provider_pattern_settings ]

    .PARAMETER CustomPatternSettings
        Pattern settings for custom patterns.

        Body property [ custom_pattern_settings ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubSecretScanningOrgPatternConfigs -Org 'github'

        Invokes PATCH /orgs/{org}/secret-scanning/pattern-configurations

    .EXAMPLE
        Set-GitHubSecretScanningOrgPatternConfigs -Org 'github' -Body @{ pattern_config_version = '0ujsswThIGTUYm2K8FjOOfXtY1K' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/update-org-pattern-configs
        Category: secret-scanning / push-protection

    .LINK
        https://docs.github.com/rest/secret-scanning/push-protection?apiVersion=2026-03-10#update-organization-pattern-configurations
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Set-GitHubSecretScanningOrgPatternConfigs.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetSecretScanningOrgPatternConfigs')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$PatternConfigVersion,

        [object[]]$ProviderPatternSettings,

        [object[]]$CustomPatternSettings,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ PatternConfigVersion = 'pattern_config_version'; ProviderPatternSettings = 'provider_pattern_settings'; CustomPatternSettings = 'custom_pattern_settings' }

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
            Method      = 'PATCH'
            Path        = '/orgs/{org}/secret-scanning/pattern-configurations'
            OperationId = 'secret-scanning/update-org-pattern-configs'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update organization pattern configurations')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
