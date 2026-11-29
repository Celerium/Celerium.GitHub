function Get-GitHubOrganizationOrgRole {
<#
    .SYNOPSIS
        Get an organization role

    .DESCRIPTION
        The Get-GitHubOrganizationOrgRole cmdlet invokes the GET method of the /orgs/{org}/organization-roles/{role_id} endpoint (Get an organization role)

        Gets an organization role that is available to this organization. For more information on organization roles, see "Using organization roles (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/using-organization-roles)."

        To use this endpoint, the authenticated user must be one of:

        - An administrator for the organization.
        - An organization member (or a member of a team) assigned a custom organization role that includes the View organization roles ('read_organization_custom_org_role') permission. For more information, see "Permissions for organization access (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/permissions-of-custom-organization-roles#permissions-for-organization-access)."

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/organization-roles/{role_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RoleId
        The unique identifier of the role.

        Path parameter [ role_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationOrgRole -Org 'github' -RoleId 1

        Invokes GET /orgs/{org}/organization-roles/{role_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/get-org-role
        Category: orgs / organization-roles

    .LINK
        https://docs.github.com/rest/orgs/organization-roles?apiVersion=2026-03-10#get-an-organization-role
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOrgRole.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationOrgRole')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RoleId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RoleId = 'role_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/organization-roles/{role_id}'
            OperationId = 'orgs/get-org-role'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
