function Get-GitHubOrganizationPendingInvitations {
<#
    .SYNOPSIS
        List pending organization invitations

    .DESCRIPTION
        The Get-GitHubOrganizationPendingInvitations cmdlet invokes the GET method of the /orgs/{org}/invitations endpoint (List pending organization invitations)

        The return hash contains a 'role' field which refers to the Organization
        Invitation role and will be one of the following values: 'direct_member', 'admin',
        'billing_manager', or 'hiring_manager'. If the invitee is not a GitHub
        member, the 'login' field in the return hash will be 'null'.

        Endpoint: GET /orgs/{org}/invitations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER Role
        Filter invitations by their member role.

        Query parameter [ role ]

        Default value: all

        Allowed values:
        'all', 'admin', 'direct_member', 'billing_manager', 'hiring_manager'

    .PARAMETER InvitationSource
        Filter invitations by their invitation source.

        Query parameter [ invitation_source ]

        Default value: all

        Allowed values:
        'all', 'member', 'scim'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationPendingInvitations -Org 'github'

        Invokes GET /orgs/{org}/invitations

    .EXAMPLE
        Get-GitHubOrganizationPendingInvitations -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-pending-invitations
        Category: orgs / members

    .LINK
        https://docs.github.com/rest/orgs/members?apiVersion=2026-03-10#list-pending-organization-invitations
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationPendingInvitations.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationPendingInvitations')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$PerPage,

        [long]$Page,

        [ValidateSet('all', 'admin', 'direct_member', 'billing_manager', 'hiring_manager')]
        [string]$Role,

        [ValidateSet('all', 'member', 'scim')]
        [string]$InvitationSource,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page'; Role = 'role'; InvitationSource = 'invitation_source' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/invitations'
            OperationId = 'orgs/list-pending-invitations'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
