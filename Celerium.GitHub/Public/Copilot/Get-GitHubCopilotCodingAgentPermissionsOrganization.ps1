function Get-GitHubCopilotCodingAgentPermissionsOrganization {
<#
    .SYNOPSIS
        Get Copilot cloud agent permissions for an organization

    .DESCRIPTION
        The Get-GitHubCopilotCodingAgentPermissionsOrganization cmdlet invokes the GET method of the /orgs/{org}/copilot/coding-agent/permissions endpoint (Get Copilot cloud agent permissions for an organization)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Gets information about which repositories in an organization have been enabled
        or disabled for the Copilot cloud agent.

        Organization owners and members with a custom organization role that includes
        either the 'View organization Copilot cloud agent settings' or 'Manage organization
        Copilot cloud agent settings' permission can use this endpoint to view whether
        Copilot cloud agent is enabled for all repositories, selected repositories, or
        no repositories owned by the organization.

        OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/copilot/coding-agent/permissions
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotCodingAgentPermissionsOrganization -Org 'github'

        Invokes GET /orgs/{org}/copilot/coding-agent/permissions

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/get-copilot-coding-agent-permissions-organization
        Category: copilot / copilot-coding-agent-management

    .LINK
        https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#get-copilot-cloud-agent-permissions-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotCodingAgentPermissionsOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotCodingAgentPermissionsOrganization')]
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
            Path        = '/orgs/{org}/copilot/coding-agent/permissions'
            OperationId = 'copilot/get-copilot-coding-agent-permissions-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
