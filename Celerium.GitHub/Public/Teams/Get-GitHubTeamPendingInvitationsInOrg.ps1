function Get-GitHubTeamPendingInvitationsInOrg {
<#
    .SYNOPSIS
        List pending team invitations

    .DESCRIPTION
        The Get-GitHubTeamPendingInvitationsInOrg cmdlet invokes the GET method of the /orgs/{org}/teams/{team_slug}/invitations endpoint (List pending team invitations)

        The return hash contains a 'role' field which refers to the Organization Invitation role and will be one of the following values: 'direct_member', 'admin', 'billing_manager', 'hiring_manager', or 'reinstate'. If the invitee is not a GitHub member, the 'login' field in the return hash will be 'null'.
        [!NOTE]
        You can also specify a team by 'org_id' and 'team_id' using the route 'GET /organizations/{org_id}/team/{team_id}/invitations'.

        Endpoint: GET /orgs/{org}/teams/{team_slug}/invitations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER TeamSlug
        The slug of the team name.

        Path parameter [ team_slug ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubTeamPendingInvitationsInOrg -Org 'github' -TeamSlug 'justice-league'

        Invokes GET /orgs/{org}/teams/{team_slug}/invitations

    .EXAMPLE
        Get-GitHubTeamPendingInvitationsInOrg -Org 'github' -TeamSlug 'justice-league' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/list-pending-invitations-in-org
        Category: teams / members

    .LINK
        https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-pending-team-invitations
        https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamPendingInvitationsInOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHTeamPendingInvitationsInOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TeamSlug,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/orgs/{org}/teams/{team_slug}/invitations'
            OperationId = 'teams/list-pending-invitations-in-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
