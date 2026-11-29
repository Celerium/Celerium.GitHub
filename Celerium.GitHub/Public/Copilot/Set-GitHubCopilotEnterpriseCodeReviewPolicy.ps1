function Set-GitHubCopilotEnterpriseCodeReviewPolicy {
<#
    .SYNOPSIS
        Set the Copilot code review policy for an enterprise

    .DESCRIPTION
        The Set-GitHubCopilotEnterpriseCodeReviewPolicy cmdlet invokes the PUT method of the /enterprises/{enterprise}/copilot/policies/code-review endpoint (Set the Copilot code review policy for an enterprise)

        Sets the configured Copilot code review policy for an enterprise, using the same
        asynchronous propagation and notifications as enterprise settings. Policies that
        depend on Copilot code review keep their values.

        Enterprise owners and users with the 'write_enterprise_ai_controls' permission can use this endpoint.
        OAuth app tokens and personal access tokens (classic) need the 'admin:enterprise' scope.
        GitHub App tokens and fine-grained personal access tokens are not supported.

        Standalone enterprises support enabled and disabled policies, but cannot delegate
        policy to organization administrators. Invalid or unsupported input does not change any policy.

        Endpoint: PUT /enterprises/{enterprise}/copilot/policies/code-review
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER PolicyState
        The enterprise's Copilot code review policy.

        Required unless -Body is used

        Body property [ policy_state ]

        Allowed values:
        'enabled_for_all_organizations', 'disabled_for_all_organizations', 'configured_by_organization_admins'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCopilotEnterpriseCodeReviewPolicy -Enterprise '<enterprise>' -PolicyState 'enabled_for_all_organizations' -Body @{ key = 'value' }

        Invokes PUT /enterprises/{enterprise}/copilot/policies/code-review

    .EXAMPLE
        Set-GitHubCopilotEnterpriseCodeReviewPolicy -Enterprise '<enterprise>' -Body @{ policy_state = 'enabled_for_all_organizations' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/set-enterprise-code-review-policy
        Category: copilot / copilot-code-review
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#set-the-copilot-code-review-policy-for-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotEnterpriseCodeReviewPolicy.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotEnterpriseCodeReviewPolicy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('enabled_for_all_organizations', 'disabled_for_all_organizations', 'configured_by_organization_admins')]
        [string]$PolicyState,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }
        $BodyMap = @{ PolicyState = 'policy_state' }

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
            Path        = '/enterprises/{enterprise}/copilot/policies/code-review'
            OperationId = 'copilot/set-enterprise-code-review-policy'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set the Copilot code review policy for an enterprise')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
