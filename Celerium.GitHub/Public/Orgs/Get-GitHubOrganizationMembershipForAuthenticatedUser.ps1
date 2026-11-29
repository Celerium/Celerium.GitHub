function Get-GitHubOrganizationMembershipForAuthenticatedUser {
<#
    .SYNOPSIS
        Get an organization membership for the authenticated user

    .DESCRIPTION
        The Get-GitHubOrganizationMembershipForAuthenticatedUser cmdlet invokes the GET method of the /user/memberships/orgs/{org} endpoint (Get an organization membership for the authenticated user)

        If the authenticated user is an active or pending member of the organization, this endpoint will return the user's membership. If the authenticated user is not affiliated with the organization, a '404' is returned. This endpoint will return a '403' if the request is made by a GitHub App that is blocked by the organization.

        Endpoint: GET /user/memberships/orgs/{org}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationMembershipForAuthenticatedUser -Org 'github'

        Invokes GET /user/memberships/orgs/{org}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/get-membership-for-authenticated-user
        Category: orgs / members

    .LINK
        https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#get-an-organization-membership-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationMembershipForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationMembershipForAuthenticatedUser')]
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
            Path        = '/user/memberships/orgs/{org}'
            OperationId = 'orgs/get-membership-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
