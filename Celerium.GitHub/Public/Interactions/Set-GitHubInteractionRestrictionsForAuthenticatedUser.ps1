function Set-GitHubInteractionRestrictionsForAuthenticatedUser {
<#
    .SYNOPSIS
        Set interaction restrictions for your public repositories

    .DESCRIPTION
        The Set-GitHubInteractionRestrictionsForAuthenticatedUser cmdlet invokes the PUT method of the /user/interaction-limits endpoint (Set interaction restrictions for your public repositories)

        Temporarily restricts which type of GitHub user can interact with your public repositories. Setting the interaction limit at the user level will overwrite any interaction limits that are set for individual repositories owned by the user.

        Endpoint: PUT /user/interaction-limits
        API version: 2026-03-10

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
        Set-GitHubInteractionRestrictionsForAuthenticatedUser -Limit 'existing_users' -Body @{ key = 'value' }

        Invokes PUT /user/interaction-limits

    .EXAMPLE
        Set-GitHubInteractionRestrictionsForAuthenticatedUser -Body @{ limit = 'existing_users' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: interactions/set-restrictions-for-authenticated-user
        Category: interactions / user
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/interactions/user?apiVersion=2026-03-10#set-interaction-restrictions-for-your-public-repositories
        https://celerium.github.io/Celerium.GitHub/site/Interactions/Set-GitHubInteractionRestrictionsForAuthenticatedUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetInteractionRestrictionsForAuthenticatedUser')]
    param (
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

        $BodyMap = @{ Limit = 'limit'; Expiry = 'expiry' }

        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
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
            Path        = '/user/interaction-limits'
            OperationId = 'interactions/set-restrictions-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set interaction restrictions for your public repositories')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
