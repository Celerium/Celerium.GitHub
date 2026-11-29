function Set-GitHubActionsCacheRetentionLimitForRepository {
<#
    .SYNOPSIS
        Set GitHub Actions cache retention limit for a repository

    .DESCRIPTION
        The Set-GitHubActionsCacheRetentionLimitForRepository cmdlet invokes the PUT method of the /repos/{owner}/{repo}/actions/cache/retention-limit endpoint (Set GitHub Actions cache retention limit for a repository)

        Sets GitHub Actions cache retention limit for a repository. This determines how long caches will be retained for, if
        not manually removed or evicted due to size constraints.

        OAuth tokens and personal access tokens (classic) need the 'admin:repository' scope to use this endpoint.

        Endpoint: PUT /repos/{owner}/{repo}/actions/cache/retention-limit
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER MaxCacheRetentionDays
        The maximum number of days to keep caches in this repository.

        Body property [ max_cache_retention_days ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsCacheRetentionLimitForRepository -Owner 'octocat' -Repo 'Hello-World'

        Invokes PUT /repos/{owner}/{repo}/actions/cache/retention-limit

    .EXAMPLE
        Set-GitHubActionsCacheRetentionLimitForRepository -Owner 'octocat' -Repo 'Hello-World' -Body @{ max_cache_retention_days = 80 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/set-actions-cache-retention-limit-for-repository
        Category: actions / cache

    .LINK
        https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#set-github-actions-cache-retention-limit-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsCacheRetentionLimitForRepository.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsCacheRetentionLimitForRepository')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [long]$MaxCacheRetentionDays,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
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
            Path        = '/repos/{owner}/{repo}/actions/cache/retention-limit'
            OperationId = 'actions/set-actions-cache-retention-limit-for-repository'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set GitHub Actions cache retention limit for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
