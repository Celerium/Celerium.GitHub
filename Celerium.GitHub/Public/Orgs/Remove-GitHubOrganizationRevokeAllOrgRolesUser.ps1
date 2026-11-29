function Remove-GitHubOrganizationRevokeAllOrgRolesUser {
<#
    .SYNOPSIS
        Remove all organization roles for a user

    .DESCRIPTION
        The Remove-GitHubOrganizationRevokeAllOrgRolesUser cmdlet invokes the DELETE method of the /orgs/{org}/organization-roles/users/{username} endpoint (Remove all organization roles for a user)

        Revokes all assigned organization roles from a user. For more information on organization roles, see "Using organization roles (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/using-organization-roles)."

        The authenticated user must be an administrator for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/organization-roles/users/{username}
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
        Remove-GitHubOrganizationRevokeAllOrgRolesUser -Org 'github' -Username 'octocat'

        Invokes DELETE /orgs/{org}/organization-roles/users/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/revoke-all-org-roles-user
        Category: orgs / organization-roles

    .LINK
        https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#remove-all-organization-roles-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Remove-GitHubOrganizationRevokeAllOrgRolesUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveOrganizationRevokeAllOrgRolesUser')]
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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/organization-roles/users/{username}'
            OperationId = 'orgs/revoke-all-org-roles-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove all organization roles for a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
