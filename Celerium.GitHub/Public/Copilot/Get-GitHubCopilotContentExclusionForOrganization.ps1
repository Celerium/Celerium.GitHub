function Get-GitHubCopilotContentExclusionForOrganization {
<#
    .SYNOPSIS
        Get Copilot content exclusion rules for an organization

    .DESCRIPTION
        The Get-GitHubCopilotContentExclusionForOrganization cmdlet invokes the GET method of the /orgs/{org}/copilot/content_exclusion endpoint (Get Copilot content exclusion rules for an organization)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Gets information about an organization's Copilot content exclusion path rules.
        To configure these settings, go to the organization's settings on GitHub.
        For more information, see "Excluding content from GitHub Copilot (https://docs.github.com/copilot/managing-copilot/configuring-and-auditing-content-exclusion/excluding-content-from-github-copilot#configuring-content-exclusions-for-your-organization)."

        Organization owners can view details about Copilot content exclusion rules for the organization.

        OAuth app tokens and personal access tokens (classic) need either the 'copilot' or 'read:org' scopes to use this endpoint.
        [!CAUTION]
        - At this time, the API does not support comments. This endpoint will not return any comments in the existing rules.
        - At this time, the API does not support duplicate keys. If your content exclusion configuration contains duplicate keys, the API will return only the last occurrence of that key. For example, if duplicate entries are present, only the final value will be included in the response.

        Endpoint: GET /orgs/{org}/copilot/content_exclusion
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotContentExclusionForOrganization -Org 'github'

        Invokes GET /orgs/{org}/copilot/content_exclusion

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/copilot-content-exclusion-for-organization
        Category: copilot / copilot-content-exclusion-management

    .LINK
        https://docs.github.com/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10#get-copilot-content-exclusion-rules-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotContentExclusionForOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotContentExclusionForOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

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
            Method      = 'GET'
            Path        = '/orgs/{org}/copilot/content_exclusion'
            OperationId = 'copilot/copilot-content-exclusion-for-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
