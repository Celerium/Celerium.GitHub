function Set-GitHubActionsCacheRetentionLimitForEnterprise {
<#
    .SYNOPSIS
        Set GitHub Actions cache retention limit for an enterprise

    .DESCRIPTION
        The Set-GitHubActionsCacheRetentionLimitForEnterprise cmdlet invokes the PUT method of the /enterprises/{enterprise}/actions/cache/retention-limit endpoint (Set GitHub Actions cache retention limit for an enterprise)

        Sets GitHub Actions cache retention limit for an enterprise. All organizations and repositories under this
        enterprise may not set a higher cache retention limit.

        OAuth tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

        Endpoint: PUT /enterprises/{enterprise}/actions/cache/retention-limit
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER MaxCacheRetentionDays
        For repositories & organizations in an enterprise, the maximum duration, in days, for which caches in a repository may be retained.

        Body property [ max_cache_retention_days ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsCacheRetentionLimitForEnterprise -Enterprise '<enterprise>'

        Invokes PUT /enterprises/{enterprise}/actions/cache/retention-limit

    .EXAMPLE
        Set-GitHubActionsCacheRetentionLimitForEnterprise -Enterprise '<enterprise>' -Body @{ max_cache_retention_days = 80 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/set-actions-cache-retention-limit-for-enterprise
        Category: actions / cache
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-retention-limit-for-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsCacheRetentionLimitForEnterprise.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsCacheRetentionLimitForEnterprise')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [long]$MaxCacheRetentionDays,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }
        $BodyMap = @{ MaxCacheRetentionDays = 'max_cache_retention_days' }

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
            Path        = '/enterprises/{enterprise}/actions/cache/retention-limit'
            OperationId = 'actions/set-actions-cache-retention-limit-for-enterprise'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set GitHub Actions cache retention limit for an enterprise')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
