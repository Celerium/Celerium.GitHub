function Get-GitHubCopilotOrganizationDetails {
<#
    .SYNOPSIS
        Get Copilot seat information and settings for an organization

    .DESCRIPTION
        The Get-GitHubCopilotOrganizationDetails cmdlet invokes the GET method of the /orgs/{org}/copilot/billing endpoint (Get Copilot seat information and settings for an organization)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Gets information about an organization's Copilot subscription, including seat breakdown
        and feature policies. To configure these settings, go to your organization's settings on GitHub.com.
        For more information, see "Managing policies for Copilot in your organization (https://docs.github.com/copilot/managing-copilot/managing-policies-for-copilot-business-in-your-organization)."

        Only organization owners can view details about the organization's Copilot Business or Copilot Enterprise subscription.

        OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'read:org' scopes to use this endpoint.

        Endpoint: GET /orgs/{org}/copilot/billing
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotOrganizationDetails -Org 'github'

        Invokes GET /orgs/{org}/copilot/billing

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/get-copilot-organization-details
        Category: copilot / copilot-user-management

    .LINK
        https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#get-copilot-seat-information-and-settings-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotOrganizationDetails.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotOrganizationDetails')]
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
            Path        = '/orgs/{org}/copilot/billing'
            OperationId = 'copilot/get-copilot-organization-details'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
