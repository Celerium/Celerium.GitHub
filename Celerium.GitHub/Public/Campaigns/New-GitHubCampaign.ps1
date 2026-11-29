function New-GitHubCampaign {
<#
    .SYNOPSIS
        Create a campaign for an organization

    .DESCRIPTION
        The New-GitHubCampaign cmdlet invokes the POST method of the /orgs/{org}/campaigns endpoint (Create a campaign for an organization)

        Create a campaign for an organization.

        The authenticated user must be an owner or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint.

        Fine-grained tokens must have the "Code scanning alerts" repository permissions (read) on all repositories included
        in the campaign.

        Endpoint: POST /orgs/{org}/campaigns
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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
        The end date and time of the campaign. The date must be in the future.

        Body property [ ends_at ]

    .PARAMETER ContactLink
        The contact link of the campaign. Must be a URI.

        Body property [ contact_link ]

    .PARAMETER CodeScanningAlerts
        The code scanning alerts to include in this campaign

        Body property [ code_scanning_alerts ]

    .PARAMETER GenerateIssues
        If true, will automatically generate issues for the campaign. The default is false.

        Body property [ generate_issues ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCampaign -Org 'github'

        Invokes POST /orgs/{org}/campaigns

    .EXAMPLE
        New-GitHubCampaign -Org 'github' -Body @{ name = 'Critical CodeQL alerts' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: campaigns/create-campaign
        Category: campaigns / campaigns

    .LINK
        https://docs.github.com/rest/campaigns/campaigns?apiVersion=2026-03-10#create-a-campaign-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Campaigns/New-GitHubCampaign.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCampaign')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Name,

        [string]$Description,

        [string[]]$Managers,

        [string[]]$TeamManagers,

        [string]$EndsAt,

        [string]$ContactLink,

        [object[]]$CodeScanningAlerts,

        [switch]$GenerateIssues,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Name = 'name'; Description = 'description'; Managers = 'managers'; TeamManagers = 'team_managers'; EndsAt = 'ends_at'; ContactLink = 'contact_link'; CodeScanningAlerts = 'code_scanning_alerts'; GenerateIssues = 'generate_issues' }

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
            elseif ($null -ne $RequestBody) { throw 'The -Body value must be a hashtable or object when it is combined with other body parameters' }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/orgs/{org}/campaigns'
            OperationId = 'campaigns/create-campaign'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a campaign for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
