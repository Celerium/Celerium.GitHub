function Set-GitHubCopilotTeamCustomizations {
<#
    .SYNOPSIS
        Set Copilot customizations for a team

    .DESCRIPTION
        The Set-GitHubCopilotTeamCustomizations cmdlet invokes the PUT method of the /orgs/{org}/teams/{team_slug}/copilot/customizations endpoint (Set Copilot customizations for a team)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Replaces the GitHub-managed Copilot customizations of a team, creating them on the first write.

        The authenticated user must be an organization owner or a team maintainer. Teams that keep their
        customizations in a repository return '409'. Documents that fail validation return '422' with the reason.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/teams/{team_slug}/copilot/customizations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER TeamSlug
        The slug of the team name.

        Path parameter [ team_slug ]

    .PARAMETER PluginAssignments
        Plugins assigned to the team, keyed by 'PLUGIN@MARKETPLACE'.

    .PARAMETER ExtraKnownMarketplaces
        Additional plugin marketplaces available to the team, keyed by marketplace name.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCopilotTeamCustomizations -Org 'github' -TeamSlug 'justice-league'

        Invokes PUT /orgs/{org}/teams/{team_slug}/copilot/customizations

    .EXAMPLE
        Set-GitHubCopilotTeamCustomizations -Org 'github' -TeamSlug 'justice-league' -Body @{ pluginAssignments = @{ key = 'value' } }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/set-copilot-team-customizations
        Category: copilot / copilot-team-customizations
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#set-copilot-customizations-for-a-team
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotTeamCustomizations.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCopilotTeamCustomizations')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$TeamSlug,

        [object]$PluginAssignments,

        [object]$ExtraKnownMarketplaces,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; TeamSlug = 'team_slug' }
        $BodyMap = @{ PluginAssignments = 'pluginAssignments'; ExtraKnownMarketplaces = 'extraKnownMarketplaces' }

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
            Path        = '/orgs/{org}/teams/{team_slug}/copilot/customizations'
            OperationId = 'copilot/set-copilot-team-customizations'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set Copilot customizations for a team')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
