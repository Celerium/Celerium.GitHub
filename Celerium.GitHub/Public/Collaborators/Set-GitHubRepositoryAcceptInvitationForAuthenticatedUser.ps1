function Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser {
<#
    .SYNOPSIS
        Accept a repository invitation

    .DESCRIPTION
        The Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser cmdlet invokes the PATCH method of the /user/repository_invitations/{invitation_id} endpoint (Accept a repository invitation)

        Endpoint: PATCH /user/repository_invitations/{invitation_id}
        API version: 2026-03-10

    .PARAMETER InvitationId
        The unique identifier of the invitation.

        Path parameter [ invitation_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser -InvitationId 1

        Invokes PATCH /user/repository_invitations/{invitation_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/accept-invitation-for-authenticated-user
        Category: collaborators / invitations
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/collaborators/invitations?apiVersion=2026-03-10#accept-a-repository-invitation
        https://celerium.github.io/Celerium.GitHub/site/Collaborators/Set-GitHubRepositoryAcceptInvitationForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryAcceptInvitationForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$InvitationId,

        [string]$Accept
    )

    process {

        $PathMap = @{ InvitationId = 'invitation_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'PATCH'
            Path        = '/user/repository_invitations/{invitation_id}'
            OperationId = 'repos/accept-invitation-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Accept a repository invitation')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
