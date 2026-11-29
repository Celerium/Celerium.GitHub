function Get-GitHubCopilotSeatDetailsForUser {
<#
    .SYNOPSIS
        Get Copilot seat assignment details for a user

    .DESCRIPTION
        The Get-GitHubCopilotSeatDetailsForUser cmdlet invokes the GET method of the /orgs/{org}/members/{username}/copilot endpoint (Get Copilot seat assignment details for a user)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Gets the GitHub Copilot seat details for a member of an organization who currently has access to GitHub Copilot.

        The seat object contains information about the user's most recent Copilot activity. Users must have telemetry enabled in their IDE for Copilot in the IDE activity to be reflected in 'last_activity_at'.
        For more information about activity data, see Metrics data properties for GitHub Copilot (https://docs.github.com/copilot/reference/metrics-data).

        Only organization owners can view Copilot seat assignment details for members of their organization.

        OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'read:org' scopes to use this endpoint.

        Endpoint: GET /orgs/{org}/members/{username}/copilot
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotSeatDetailsForUser -Org 'github' -Username 'octocat'

        Invokes GET /orgs/{org}/members/{username}/copilot

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/get-copilot-seat-details-for-user
        Category: copilot / copilot-user-management

    .LINK
        https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#get-copilot-seat-assignment-details-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotSeatDetailsForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotSeatDetailsForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; Username = 'username' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/members/{username}/copilot'
            OperationId = 'copilot/get-copilot-seat-details-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
