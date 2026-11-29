function Get-GitHubOrganizationCheckPublicMembershipForUser {
<#
    .SYNOPSIS
        Check public organization membership for a user

    .DESCRIPTION
        The Get-GitHubOrganizationCheckPublicMembershipForUser cmdlet invokes the GET method of the /orgs/{org}/public_members/{username} endpoint (Check public organization membership for a user)

        Check if the provided user is a public member of the organization.

        Endpoint: GET /orgs/{org}/public_members/{username}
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
        Get-GitHubOrganizationCheckPublicMembershipForUser -Org 'github' -Username 'octocat'

        Invokes GET /orgs/{org}/public_members/{username}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/check-public-membership-for-user
        Category: orgs / members
        Boolean endpoint: returns $true for a 204 response & $false for a 404 response

    .LINK
        https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#check-public-organization-membership-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCheckPublicMembershipForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationCheckPublicMembershipForUser')]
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
            Path        = '/orgs/{org}/public_members/{username}'
            OperationId = 'orgs/check-public-membership-for-user'
            PathParameters = $PathValues
            StatusCodeAsBoolean = $true
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
