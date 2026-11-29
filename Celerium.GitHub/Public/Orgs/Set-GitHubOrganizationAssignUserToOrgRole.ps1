function Set-GitHubOrganizationAssignUserToOrgRole {
<#
    .SYNOPSIS
        Assign an organization role to a user

    .DESCRIPTION
        The Set-GitHubOrganizationAssignUserToOrgRole cmdlet invokes the PUT method of the /orgs/{org}/organization-roles/users/{username}/{role_id} endpoint (Assign an organization role to a user)

        Assigns an organization role to a member of an organization. For more information on organization roles, see "Using organization roles (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/using-organization-roles)."

        The authenticated user must be an administrator for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/organization-roles/users/{username}/{role_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER RoleId
        The unique identifier of the role.

        Path parameter [ role_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubOrganizationAssignUserToOrgRole -Org 'github' -Username 'octocat' -RoleId 1

        Invokes PUT /orgs/{org}/organization-roles/users/{username}/{role_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/assign-user-to-org-role
        Category: orgs / organization-roles

    .LINK
        https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#assign-an-organization-role-to-a-user
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationAssignUserToOrgRole.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetOrganizationAssignUserToOrgRole')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RoleId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; Username = 'username'; RoleId = 'role_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/orgs/{org}/organization-roles/users/{username}/{role_id}'
            OperationId = 'orgs/assign-user-to-org-role'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Assign an organization role to a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
