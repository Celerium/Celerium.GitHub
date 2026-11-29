function Remove-GitHubOrganizationCancelInvitation {
<#
    .SYNOPSIS
        Cancel an organization invitation

    .DESCRIPTION
        The Remove-GitHubOrganizationCancelInvitation cmdlet invokes the DELETE method of the /orgs/{org}/invitations/{invitation_id} endpoint (Cancel an organization invitation)

        Cancel an organization invitation. In order to cancel an organization invitation, the authenticated user must be an organization owner.

        This endpoint triggers notifications (https://docs.github.com/github/managing-subscriptions-and-notifications-on-github/about-notifications).

        Endpoint: DELETE /orgs/{org}/invitations/{invitation_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER InvitationId
        The unique identifier of the invitation.

        Path parameter [ invitation_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubOrganizationCancelInvitation -Org 'github' -InvitationId 1

        Invokes DELETE /orgs/{org}/invitations/{invitation_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/cancel-invitation
        Category: orgs / members

    .LINK
        https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#cancel-an-organization-invitation
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationCancelInvitation.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveOrganizationCancelInvitation')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$InvitationId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; InvitationId = 'invitation_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/invitations/{invitation_id}'
            OperationId = 'orgs/cancel-invitation'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Cancel an organization invitation')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
