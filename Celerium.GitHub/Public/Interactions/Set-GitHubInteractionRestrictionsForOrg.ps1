function Set-GitHubInteractionRestrictionsForOrg {
<#
    .SYNOPSIS
        Set interaction restrictions for an organization

    .DESCRIPTION
        The Set-GitHubInteractionRestrictionsForOrg cmdlet invokes the PUT method of the /orgs/{org}/interaction-limits endpoint (Set interaction restrictions for an organization)

        Temporarily restricts interactions to a certain type of GitHub user in any public repository in the given organization. You must be an organization owner to set these restrictions. Setting the interaction limit at the organization level will overwrite any interaction limits that are set for individual repositories owned by the organization.

        Endpoint: PUT /orgs/{org}/interaction-limits
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Limit
        The type of GitHub user that can comment, open issues, or create pull requests while the interaction limit is in effect.

        Required unless -Body is used

        Allowed values:
        'existing_users', 'contributors_only', 'collaborators_only'

    .PARAMETER Expiry
        The duration of the interaction restriction. Default: 'one_day'.

        Allowed values:
        'one_day', 'three_days', 'one_week', 'one_month', 'six_months'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubInteractionRestrictionsForOrg -Org 'github' -Limit 'existing_users' -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/interaction-limits

    .EXAMPLE
        Set-GitHubInteractionRestrictionsForOrg -Org 'github' -Body @{ limit = 'existing_users' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/set-restrictions-for-org
        Category: interactions / orgs

    .LINK
        https://docs.github.com/rest/interactions/orgs?apiVersion=2026-03-10#set-interaction-restrictions-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionRestrictionsForOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetInteractionRestrictionsForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('existing_users', 'contributors_only', 'collaborators_only')]
        [string]$Limit,

        [ValidateSet('one_day', 'three_days', 'one_week', 'one_month', 'six_months')]
        [string]$Expiry,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Limit = 'limit'; Expiry = 'expiry' }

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
            Path        = '/orgs/{org}/interaction-limits'
            OperationId = 'interactions/set-restrictions-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set interaction restrictions for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
