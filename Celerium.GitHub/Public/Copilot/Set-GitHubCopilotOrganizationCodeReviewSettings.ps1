function Set-GitHubCopilotOrganizationCodeReviewSettings {
<#
    .SYNOPSIS
        Update Copilot code review settings for an organization

    .DESCRIPTION
        The Set-GitHubCopilotOrganizationCodeReviewSettings cmdlet invokes the PATCH method of the /orgs/{org}/copilot/code-review/settings endpoint (Update Copilot code review settings for an organization)

        Updates the Copilot code review settings for an organization. Omitted settings are not changed.
        Set 'default_review_effort' to 'inherit' to clear the organization's value so repositories use the
        inherited default again. Changes use the same audit logging and telemetry as organization settings.

        Organization owners can use this endpoint.
        OAuth app tokens and personal access tokens (classic) need either the
        'manage_billing:copilot' or 'admin:org' scope.
        GitHub App tokens and fine-grained personal access tokens are not supported.

        When a submitted setting cannot be changed by the organization, the request fails with '409' and the
        code 'SETTING_NOT_EDITABLE'. The whole request is validated before any change is made, so invalid input
        and conflicts do not change any setting.

        Endpoint: PATCH /orgs/{org}/copilot/code-review/settings
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER DefaultReviewEffort
        The default review effort for repositories that do not choose their own. Use 'inherit' to clear the organization's value. Only efforts listed in the settings' 'available_review_efforts' are accepted, and a rejected effort's error message lists them. For more information, see Review effort level (https://docs.github.com/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/code-review#review-effort-level).

        Body property [ default_review_effort ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCopilotOrganizationCodeReviewSettings -Org 'github'

        Invokes PATCH /orgs/{org}/copilot/code-review/settings

    .EXAMPLE
        Set-GitHubCopilotOrganizationCodeReviewSettings -Org 'github' -Body @{ default_review_effort = 'balanced' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/update-organization-code-review-settings
        Category: copilot / copilot-code-review
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#update-copilot-code-review-settings-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotOrganizationCodeReviewSettings.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotOrganizationCodeReviewSettings')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$DefaultReviewEffort,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ DefaultReviewEffort = 'default_review_effort' }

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
            Path        = '/orgs/{org}/copilot/code-review/settings'
            OperationId = 'copilot/update-organization-code-review-settings'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update Copilot code review settings for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
