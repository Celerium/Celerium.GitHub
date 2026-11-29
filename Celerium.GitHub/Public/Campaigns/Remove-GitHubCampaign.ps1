function Remove-GitHubCampaign {
<#
    .SYNOPSIS
        Delete a campaign for an organization

    .DESCRIPTION
        The Remove-GitHubCampaign cmdlet invokes the DELETE method of the /orgs/{org}/campaigns/{campaign_number} endpoint (Delete a campaign for an organization)

        Deletes a campaign in an organization.

        The authenticated user must be an owner or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint.

        Endpoint: DELETE /orgs/{org}/campaigns/{campaign_number}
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
        Remove-GitHubCampaign -Org 'github' -CampaignNumber 1

        Invokes DELETE /orgs/{org}/campaigns/{campaign_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: campaigns/delete-campaign
        Category: campaigns / campaigns

    .LINK
        https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#delete-a-campaign-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Campaigns/Remove-GitHubCampaign.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCampaign')]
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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/campaigns/{campaign_number}'
            OperationId = 'campaigns/delete-campaign'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a campaign for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
