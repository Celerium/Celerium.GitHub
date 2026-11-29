function New-GitHubCopilotAddOrganizationsToEnterpriseCodingAgentPolicy {
<#
    .SYNOPSIS
        Add organizations to the enterprise coding agent policy

    .DESCRIPTION
        The New-GitHubCopilotAddOrganizationsToEnterpriseCodingAgentPolicy cmdlet invokes the POST method of the /enterprises/{enterprise}/copilot/policies/coding_agent/organizations endpoint (Add organizations to the enterprise coding agent policy)

        Enables Copilot cloud agent for the specified organizations within the enterprise.

        The enterprise's coding agent policy must be set to 'enabled_for_selected_orgs' before
        using this endpoint. Organizations can be specified by login or matched via custom properties.

        Only organizations that have Copilot enabled and belong to the enterprise will be affected.

        Only enterprise owners can add organizations to the coding agent policy.

        OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'admin:enterprise' scopes to use this endpoint.

        Endpoint: POST /enterprises/{enterprise}/copilot/policies/coding_agent/organizations
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER Organizations
        List of organization logins within the enterprise to enable Copilot cloud agent for.

    .PARAMETER CustomProperties
        List of custom property filters to match organizations. Organizations matching any of the specified property name/value pairs will be included. This is a one-time operation, setting the property on an organization in the future will not automatically update its coding agent policy.

        Body property [ custom_properties ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values
        The organizations to enable Copilot cloud agent for

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCopilotAddOrganizationsToEnterpriseCodingAgentPolicy -Enterprise '<enterprise>'

        Invokes POST /enterprises/{enterprise}/copilot/policies/coding_agent/organizations

    .EXAMPLE
        New-GitHubCopilotAddOrganizationsToEnterpriseCodingAgentPolicy -Enterprise '<enterprise>' -Body @{ organizations = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/add-organizations-to-enterprise-coding-agent-policy
        Category: copilot / copilot-coding-agent-management
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#add-organizations-to-the-enterprise-coding-agent-policy
        https://celerium.github.io/Celerium.GitHub/site/Copilot/New-GitHubCopilotAddOrganizationsToEnterpriseCodingAgentPolicy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCopilotAddOrganizationsToEnterpriseCodingAgentPolicy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [string[]]$Organizations,

        [object[]]$CustomProperties,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }
        $BodyMap = @{ Organizations = 'organizations'; CustomProperties = 'custom_properties' }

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
            Path        = '/enterprises/{enterprise}/copilot/policies/coding_agent/organizations'
            OperationId = 'copilot/add-organizations-to-enterprise-coding-agent-policy'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Add organizations to the enterprise coding agent policy')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
