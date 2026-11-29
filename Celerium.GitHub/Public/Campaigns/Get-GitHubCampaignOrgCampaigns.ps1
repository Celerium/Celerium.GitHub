function Get-GitHubCampaignOrgCampaigns {
<#
    .SYNOPSIS
        List campaigns for an organization

    .DESCRIPTION
        The Get-GitHubCampaignOrgCampaigns cmdlet invokes the GET method of the /orgs/{org}/campaigns endpoint (List campaigns for an organization)

        Lists campaigns in an organization.

        The authenticated user must be an owner or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/campaigns
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER State
        If specified, only campaigns with this state will be returned.

        Query parameter [ state ]

        Allowed values:
        'open', 'closed'

    .PARAMETER Sort
        The property by which to sort the results.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated', 'ends_at', 'published'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCampaignOrgCampaigns -Org 'github'

        Invokes GET /orgs/{org}/campaigns

    .EXAMPLE
        Get-GitHubCampaignOrgCampaigns -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: campaigns/list-org-campaigns
        Category: campaigns / campaigns

    .LINK
        https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#list-campaigns-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Campaigns/Get-GitHubCampaignOrgCampaigns.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCampaignOrgCampaigns')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$Page,

        [long]$PerPage,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [ValidateSet('open', 'closed')]
        [string]$State,

        [ValidateSet('created', 'updated', 'ends_at', 'published')]
        [string]$Sort,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Page = 'page'; PerPage = 'per_page'; Direction = 'direction'; State = 'state'; Sort = 'sort' }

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
            Path        = '/orgs/{org}/campaigns'
            OperationId = 'campaigns/list-org-campaigns'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
