function Get-GitHubOrganizationCheckMembershipForUser {
<#
    .SYNOPSIS
        Check organization membership for a user

    .DESCRIPTION
        The Get-GitHubOrganizationCheckMembershipForUser cmdlet invokes the GET method of the /orgs/{org}/members/{username} endpoint (Check organization membership for a user)

        Check if a user is, publicly or privately, a member of the organization.

        Endpoint: GET /orgs/{org}/members/{username}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER OutFile
        The path of the file the downloaded content is saved to. A file info object is returned

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationCheckMembershipForUser -Org 'github' -Username 'octocat'

        Invokes GET /orgs/{org}/members/{username}

    .EXAMPLE
        Get-GitHubOrganizationCheckMembershipForUser -Org 'github' -Username 'octocat' -OutFile '.\download.bin'

        Saves the downloaded content to a file

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/check-membership-for-user
        Category: orgs / members
        Boolean endpoint: returns $true for a 204 response & $false for a 404 response

    .LINK
        https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#check-organization-membership-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCheckMembershipForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationCheckMembershipForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [string]$OutFile,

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
            Path        = '/orgs/{org}/members/{username}'
            OperationId = 'orgs/check-membership-for-user'
            PathParameters = $PathValues
            StatusCodeAsBoolean = $true
        }
        foreach ($PassThrough in 'Accept', 'OutFile') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
