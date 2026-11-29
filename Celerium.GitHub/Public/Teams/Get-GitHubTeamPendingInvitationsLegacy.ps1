function Get-GitHubTeamPendingInvitationsLegacy {
<#
    .SYNOPSIS
        List pending team invitations (Legacy)

    .DESCRIPTION
        The Get-GitHubTeamPendingInvitationsLegacy cmdlet invokes the GET method of the /teams/{team_id}/invitations endpoint (List pending team invitations (Legacy))

        [!WARNING]
        Endpoint closing down notice: This endpoint route is closing down and will be removed from the Teams API. We recommend migrating your existing code to use the new 'List pending team invitations' (https://docs.github.com/rest/teams/members#list-pending-team-invitations) endpoint.

        The return hash contains a 'role' field which refers to the Organization Invitation role and will be one of the following values: 'direct_member', 'admin', 'billing_manager', 'hiring_manager', or 'reinstate'. If the invitee is not a GitHub member, the 'login' field in the return hash will be 'null'.

        Endpoint: GET /teams/{team_id}/invitations
        API version: 2026-03-10

    .PARAMETER TeamId
        The unique identifier of the team.

        Path parameter [ team_id ]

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
        Get-GitHubTeamPendingInvitationsLegacy -TeamId 1

        Invokes GET /teams/{team_id}/invitations

    .EXAMPLE
        Get-GitHubTeamPendingInvitationsLegacy -TeamId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: teams/list-pending-invitations-legacy
        Category: teams / members
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#list-pending-team-invitations-legacy
        https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamPendingInvitationsLegacy.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHTeamPendingInvitationsLegacy')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$TeamId,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        Write-Warning 'The GET /teams/{team_id}/invitations endpoint is deprecated by GitHub'

        $PathMap = @{ TeamId = 'team_id' }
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
            Path        = '/teams/{team_id}/invitations'
            OperationId = 'teams/list-pending-invitations-legacy'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
