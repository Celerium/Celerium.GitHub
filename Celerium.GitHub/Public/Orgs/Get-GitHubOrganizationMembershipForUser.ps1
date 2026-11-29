function Get-GitHubOrganizationMembershipForUser {
<#
    .SYNOPSIS
        Get organization membership for a user

    .DESCRIPTION
        The Get-GitHubOrganizationMembershipForUser cmdlet invokes the GET method of the /orgs/{org}/memberships/{username} endpoint (Get organization membership for a user)

        In order to get a user's membership with an organization, the authenticated user must be an organization member. The 'state' parameter in the response can be used to identify the user's membership status.

        Endpoint: GET /orgs/{org}/memberships/{username}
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
        Get-GitHubOrganizationMembershipForUser -Org 'github' -Username 'octocat'

        Invokes GET /orgs/{org}/memberships/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/get-membership-for-user
        Category: orgs / members

    .LINK
        https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#get-organization-membership-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationMembershipForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationMembershipForUser')]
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
            Path        = '/orgs/{org}/memberships/{username}'
            OperationId = 'orgs/get-membership-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
