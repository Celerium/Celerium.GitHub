function Set-GitHubCampaign {
<#
    .SYNOPSIS
        Update a campaign

    .DESCRIPTION
        The Set-GitHubCampaign cmdlet invokes the PATCH method of the /orgs/{org}/campaigns/{campaign_number} endpoint (Update a campaign)

        Updates a campaign in an organization.

        The authenticated user must be an owner or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint.

        Endpoint: PATCH /orgs/{org}/campaigns/{campaign_number}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER CampaignNumber
        The campaign number.

        Path parameter [ campaign_number ]

    .PARAMETER Name
        The name of the campaign

    .PARAMETER Description
        A description for the campaign

    .PARAMETER Managers
        The logins of the users to set as the campaign managers. At this time, only a single manager can be supplied.

    .PARAMETER TeamManagers
        The slugs of the teams to set as the campaign managers.

        Body property [ team_managers ]

    .PARAMETER EndsAt
        The end date and time of the campaign, in ISO 8601 format':' YYYY-MM-DDTHH:MM:SSZ.

        Body property [ ends_at ]

    .PARAMETER ContactLink
        The contact link of the campaign. Must be a URI.

        Body property [ contact_link ]

    .PARAMETER State
        Indicates whether a campaign is open or closed

        Allowed values:
        'open', 'closed'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCampaign -Org 'github' -CampaignNumber 1

        Invokes PATCH /orgs/{org}/campaigns/{campaign_number}

    .EXAMPLE
        Set-GitHubCampaign -Org 'github' -CampaignNumber 1 -Body @{ name = 'Critical CodeQL alerts' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: campaigns/update-campaign
        Category: campaigns / campaigns

    .LINK
        https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#update-a-campaign
        https://celerium.github.io/Celerium.GitHub/site/Campaigns/Set-GitHubCampaign.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCampaign')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$CampaignNumber,

        [string]$Name,

        [string]$Description,

        [string[]]$Managers,

        [string[]]$TeamManagers,

        [string]$EndsAt,

        [string]$ContactLink,

        [ValidateSet('open', 'closed')]
        [string]$State,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; CampaignNumber = 'campaign_number' }
        $BodyMap = @{ Name = 'name'; Description = 'description'; Managers = 'managers'; TeamManagers = 'team_managers'; EndsAt = 'ends_at'; ContactLink = 'contact_link'; State = 'state' }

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
            Method      = 'PATCH'
            Path        = '/orgs/{org}/campaigns/{campaign_number}'
            OperationId = 'campaigns/update-campaign'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a campaign')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
