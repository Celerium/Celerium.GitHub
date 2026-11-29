function Get-GitHubCampaignSummary {
<#
    .SYNOPSIS
        Get a campaign for an organization

    .DESCRIPTION
        The Get-GitHubCampaignSummary cmdlet invokes the GET method of the /orgs/{org}/campaigns/{campaign_number} endpoint (Get a campaign for an organization)

        Gets a campaign for an organization.

        The authenticated user must be an owner or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/campaigns/{campaign_number}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER CampaignNumber
        The campaign number.

        Path parameter [ campaign_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCampaignSummary -Org 'github' -CampaignNumber 1

        Invokes GET /orgs/{org}/campaigns/{campaign_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: campaigns/get-campaign-summary
        Category: campaigns / campaigns

    .LINK
        https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#get-a-campaign-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Campaigns/Get-GitHubCampaignSummary.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCampaignSummary')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$CampaignNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; CampaignNumber = 'campaign_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/campaigns/{campaign_number}'
            OperationId = 'campaigns/get-campaign-summary'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
