function New-GitHubCodeSecurityConfiguration {
<#
    .SYNOPSIS
        Create a code security configuration

    .DESCRIPTION
        The New-GitHubCodeSecurityConfiguration cmdlet invokes the POST method of the /orgs/{org}/code-security/configurations endpoint (Create a code security configuration)

        Creates a code security configuration in an organization.

        The authenticated user must be an administrator or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

        Endpoint: POST /orgs/{org}/code-security/configurations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the code security configuration. Must be unique within the organization.

        Required unless -Body is used

    .PARAMETER Description
        A description of the code security configuration

    .PARAMETER AdvancedSecurity
        The enablement status of GitHub Advanced Security features. 'enabled' will enable both Code Security and Secret Protection features.
        [!WARNING]
        'code_security' and 'secret_protection' are deprecated values for this field. Prefer the individual 'code_security' and 'secret_protection' fields to set the status of these features.

        Body property [ advanced_security ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'code_security', 'secret_protection'

    .PARAMETER CodeSecurity
        The enablement status of GitHub Code Security features.

        Body property [ code_security ]

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER DependencyGraph
        The enablement status of Dependency Graph

        Body property [ dependency_graph ]

        Default value: enabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER DependencyGraphAutosubmitAction
        The enablement status of Automatic dependency submission

        Body property [ dependency_graph_autosubmit_action ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER DependencyGraphAutosubmitActionOptions
        Feature options for Automatic dependency submission

        Body property [ dependency_graph_autosubmit_action_options ]

    .PARAMETER DependabotAlerts
        The enablement status of Dependabot alerts

        Body property [ dependabot_alerts ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER DependabotReachability
        The enablement status of reachability analysis for Dependabot. Only available for organizations with access to reachability analysis.
        Requires Dependabot alerts to be enabled when set to 'enabled'. Must be 'disabled' when Dependabot alerts is 'disabled'.
        'not_set' leaves existing repository settings unchanged.

        Body property [ dependabot_reachability ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER DependabotSecurityUpdates
        The enablement status of Dependabot security updates

        Body property [ dependabot_security_updates ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER DependabotDelegatedAlertDismissal
        The enablement status of Dependabot delegated alert dismissal. Requires Dependabot alerts to be enabled.

        Body property [ dependabot_delegated_alert_dismissal ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER CodeScanningOptions
        Security Configuration feature options for code scanning

        Body property [ code_scanning_options ]

    .PARAMETER CodeScanningDefaultSetup
        The enablement status of code scanning default setup

        Body property [ code_scanning_default_setup ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER CodeScanningDefaultSetupOptions
        Feature options for code scanning default setup

        Body property [ code_scanning_default_setup_options ]

    .PARAMETER CodeScanningDelegatedAlertDismissal
        The enablement status of code scanning delegated alert dismissal

        Body property [ code_scanning_delegated_alert_dismissal ]

        Default value: not_set

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER SecretProtection
        The enablement status of GitHub Secret Protection features.

        Body property [ secret_protection ]

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER SecretScanning
        The enablement status of secret scanning

        Body property [ secret_scanning ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER SecretScanningPushProtection
        The enablement status of secret scanning push protection

        Body property [ secret_scanning_push_protection ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER SecretScanningDelegatedBypass
        The enablement status of secret scanning delegated bypass

        Body property [ secret_scanning_delegated_bypass ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER SecretScanningDelegatedBypassOptions
        Feature options for secret scanning delegated bypass

        Body property [ secret_scanning_delegated_bypass_options ]

    .PARAMETER SecretScanningValidityChecks
        The enablement status of secret scanning validity checks

        Body property [ secret_scanning_validity_checks ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER SecretScanningNonProviderPatterns
        The enablement status of secret scanning non provider patterns

        Body property [ secret_scanning_non_provider_patterns ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER SecretScanningGenericSecrets
        The enablement status of Copilot secret scanning

        Body property [ secret_scanning_generic_secrets ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER SecretScanningGenericSecretsPushProtection
        The enablement status of generic secrets push protection

        Body property [ secret_scanning_generic_secrets_push_protection ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER SecretScanningDelegatedAlertDismissal
        The enablement status of secret scanning delegated alert dismissal

        Body property [ secret_scanning_delegated_alert_dismissal ]

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER SecretScanningExtendedMetadata
        The enablement status of secret scanning extended metadata

        Body property [ secret_scanning_extended_metadata ]

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER PrivateVulnerabilityReporting
        The enablement status of private vulnerability reporting

        Body property [ private_vulnerability_reporting ]

        Default value: disabled

        Allowed values:
        'enabled', 'disabled', 'not_set'

    .PARAMETER Enforcement
        The enforcement status for a security configuration

        Default value: enforced

        Allowed values:
        'enforced', 'unenforced'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCodeSecurityConfiguration -Org 'github' -Name 'octo-org recommended settings' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/code-security/configurations

    .EXAMPLE
        New-GitHubCodeSecurityConfiguration -Org 'github' -Body @{ name = 'octo-org recommended settings' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/create-configuration
        Category: code-security / configurations

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#create-a-code-security-configuration
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/New-GitHubCodeSecurityConfiguration.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretProtection')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanning')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningPushProtection')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningDelegatedBypass')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningDelegatedBypassOptions')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningValidityChecks')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningNonProviderPatterns')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningGenericSecrets')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningGenericSecretsPushProtection')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningDelegatedAlertDismissal')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretScanningExtendedMetadata')]
    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCodeSecurityConfiguration')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [string]$Description,

        [ValidateSet('enabled', 'disabled', 'code_security', 'secret_protection')]
        [string]$AdvancedSecurity,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$CodeSecurity,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$DependencyGraph,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$DependencyGraphAutosubmitAction,

        [object]$DependencyGraphAutosubmitActionOptions,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$DependabotAlerts,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$DependabotReachability,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$DependabotSecurityUpdates,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$DependabotDelegatedAlertDismissal,

        [object]$CodeScanningOptions,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$CodeScanningDefaultSetup,

        [object]$CodeScanningDefaultSetupOptions,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$CodeScanningDelegatedAlertDismissal,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$SecretProtection,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$SecretScanning,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$SecretScanningPushProtection,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$SecretScanningDelegatedBypass,

        [object]$SecretScanningDelegatedBypassOptions,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$SecretScanningValidityChecks,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$SecretScanningNonProviderPatterns,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$SecretScanningGenericSecrets,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$SecretScanningGenericSecretsPushProtection,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$SecretScanningDelegatedAlertDismissal,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$SecretScanningExtendedMetadata,

        [ValidateSet('enabled', 'disabled', 'not_set')]
        [string]$PrivateVulnerabilityReporting,

        [ValidateSet('enforced', 'unenforced')]
        [string]$Enforcement,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Name = 'name'; Description = 'description'; AdvancedSecurity = 'advanced_security'; CodeSecurity = 'code_security'; DependencyGraph = 'dependency_graph'; DependencyGraphAutosubmitAction = 'dependency_graph_autosubmit_action'; DependencyGraphAutosubmitActionOptions = 'dependency_graph_autosubmit_action_options'; DependabotAlerts = 'dependabot_alerts'; DependabotReachability = 'dependabot_reachability'; DependabotSecurityUpdates = 'dependabot_security_updates'; DependabotDelegatedAlertDismissal = 'dependabot_delegated_alert_dismissal'; CodeScanningOptions = 'code_scanning_options'; CodeScanningDefaultSetup = 'code_scanning_default_setup'; CodeScanningDefaultSetupOptions = 'code_scanning_default_setup_options'; CodeScanningDelegatedAlertDismissal = 'code_scanning_delegated_alert_dismissal'; SecretProtection = 'secret_protection'; SecretScanning = 'secret_scanning'; SecretScanningPushProtection = 'secret_scanning_push_protection'; SecretScanningDelegatedBypass = 'secret_scanning_delegated_bypass'; SecretScanningDelegatedBypassOptions = 'secret_scanning_delegated_bypass_options'; SecretScanningValidityChecks = 'secret_scanning_validity_checks'; SecretScanningNonProviderPatterns = 'secret_scanning_non_provider_patterns'; SecretScanningGenericSecrets = 'secret_scanning_generic_secrets'; SecretScanningGenericSecretsPushProtection = 'secret_scanning_generic_secrets_push_protection'; SecretScanningDelegatedAlertDismissal = 'secret_scanning_delegated_alert_dismissal'; SecretScanningExtendedMetadata = 'secret_scanning_extended_metadata'; PrivateVulnerabilityReporting = 'private_vulnerability_reporting'; Enforcement = 'enforcement' }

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
            Path        = '/orgs/{org}/code-security/configurations'
            OperationId = 'code-security/create-configuration'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a code security configuration')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
