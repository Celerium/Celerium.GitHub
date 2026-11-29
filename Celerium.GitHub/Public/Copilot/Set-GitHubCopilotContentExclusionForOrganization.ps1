function Set-GitHubCopilotContentExclusionForOrganization {
<#
    .SYNOPSIS
        Set Copilot content exclusion rules for an organization

    .DESCRIPTION
        The Set-GitHubCopilotContentExclusionForOrganization cmdlet invokes the PUT method of the /orgs/{org}/copilot/content_exclusion endpoint (Set Copilot content exclusion rules for an organization)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Sets Copilot content exclusion path rules for an organization.
        To configure these settings, go to the organization's settings on GitHub.
        For more information, see "Excluding content from GitHub Copilot (https://docs.github.com/copilot/managing-copilot/configuring-and-auditing-content-exclusion/excluding-content-from-github-copilot#configuring-content-exclusions-for-your-organization)."

        Organization owners can set Copilot content exclusion rules for the organization.

        OAuth app tokens and personal access tokens (classic) need the 'copilot' scope to use this endpoint.
        [!CAUTION]
        - At this time, the API does not support comments. When using this endpoint, any existing comments in your rules will be deleted.
        - At this time, the API does not support duplicate keys. If you submit content exclusions through the API with duplicate keys, only the last occurrence will be saved. Earlier entries with the same key will be overwritten.

        Endpoint: PUT /orgs/{org}/copilot/content_exclusion
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Body
        The request body. A hashtable, object, or array that is sent as JSON
        The content exclusion rules to set

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCopilotContentExclusionForOrganization -Org 'github' -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/copilot/content_exclusion

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/set-copilot-content-exclusion-for-organization
        Category: copilot / copilot-content-exclusion-management

    .LINK
        https://docs.github.com/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10#set-copilot-content-exclusion-rules-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotContentExclusionForOrganization.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotContentExclusionForOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory)]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/orgs/{org}/copilot/content_exclusion'
            OperationId = 'copilot/set-copilot-content-exclusion-for-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Body', 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set Copilot content exclusion rules for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
