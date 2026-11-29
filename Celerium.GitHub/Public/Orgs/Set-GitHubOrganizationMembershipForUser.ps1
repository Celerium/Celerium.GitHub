function Set-GitHubOrganizationMembershipForUser {
<#
    .SYNOPSIS
        Set organization membership for a user

    .DESCRIPTION
        The Set-GitHubOrganizationMembershipForUser cmdlet invokes the PUT method of the /orgs/{org}/memberships/{username} endpoint (Set organization membership for a user)

        Only authenticated organization owners can add a member to the organization or update the member's role.

        - If the authenticated user is _adding_ a member to the organization, the invited user will receive an email inviting them to the organization. The user's membership status (https://docs.github.com/rest/orgs/members#get-organization-membership-for-a-user) will be 'pending' until they accept the invitation.

        - Authenticated users can _update_ a user's membership by passing the 'role' parameter. If the authenticated user changes a member's role to 'admin', the affected user will receive an email notifying them that they've been made an organization owner. If the authenticated user changes an owner's role to 'member', no email will be sent.

        Rate limits

        To prevent abuse, organization owners are limited to creating 50 organization invitations for an organization within a 24 hour period. If the organization is more than one month old or on a paid plan, the limit is 500 invitations per 24 hour period.

        Endpoint: PUT /orgs/{org}/memberships/{username}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Role
        The role to give the user in the organization. Can be one of:
        - 'admin' - The user will become an owner of the organization.
        - 'member' - The user will become a non-owner member of the organization.

        Default value: member

        Allowed values:
        'admin', 'member'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubOrganizationMembershipForUser -Org 'github' -Username 'octocat'

        Invokes PUT /orgs/{org}/memberships/{username}

    .EXAMPLE
        Set-GitHubOrganizationMembershipForUser -Org 'github' -Username 'octocat' -Body @{ role = 'admin' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/set-membership-for-user
        Category: orgs / members

    .LINK
        https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#set-organization-membership-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationMembershipForUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetOrganizationMembershipForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [ValidateSet('admin', 'member')]
        [string]$Role,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; Username = 'username' }
        $BodyMap = @{ Role = 'role' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PUT'
            Path        = '/orgs/{org}/memberships/{username}'
            OperationId = 'orgs/set-membership-for-user'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set organization membership for a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
