function Set-GitHubCopilotEnterpriseCodingAgentPolicy {
<#
    .SYNOPSIS
        Set the coding agent policy for an enterprise

    .DESCRIPTION
        The Set-GitHubCopilotEnterpriseCodingAgentPolicy cmdlet invokes the PUT method of the /enterprises/{enterprise}/copilot/policies/coding_agent endpoint (Set the coding agent policy for an enterprise)

        Sets the policy for Copilot cloud agent usage across an enterprise.

        Enterprise owners can configure whether Copilot cloud agent is enabled for all
        organizations, disabled for all organizations, configured by individual organization
        admins, or enabled for selected organizations only.

        Only enterprise owners can set the coding agent policy for their enterprise.

        OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'admin:enterprise' scopes to use this endpoint.

        Endpoint: PUT /enterprises/{enterprise}/copilot/policies/coding_agent
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER PolicyState
        The policy state for Copilot cloud agent in the enterprise. Can be one of 'enabled_for_all_orgs', 'disabled_for_all_orgs', 'enabled_for_selected_orgs', or 'configured_by_org_admins'.

        Required unless -Body is used

        Body property [ policy_state ]

        Allowed values:
        'enabled_for_all_orgs', 'disabled_for_all_orgs', 'enabled_for_selected_orgs', 'configured_by_org_admins'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        The coding agent policy configuration

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCopilotEnterpriseCodingAgentPolicy -Enterprise '<enterprise>' -PolicyState 'enabled_for_all_orgs' -Body @{ key = 'value' }

        Invokes PUT /enterprises/{enterprise}/copilot/policies/coding_agent

    .EXAMPLE
        Set-GitHubCopilotEnterpriseCodingAgentPolicy -Enterprise '<enterprise>' -Body @{ policy_state = 'enabled_for_all_orgs' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/set-enterprise-coding-agent-policy
        Category: copilot / copilot-coding-agent-management
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-the-coding-agent-policy-for-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotEnterpriseCodingAgentPolicy.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotEnterpriseCodingAgentPolicy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('enabled_for_all_orgs', 'disabled_for_all_orgs', 'enabled_for_selected_orgs', 'configured_by_org_admins')]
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
            Path        = '/enterprises/{enterprise}/copilot/policies/coding_agent'
            OperationId = 'copilot/set-enterprise-coding-agent-policy'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set the coding agent policy for an enterprise')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
