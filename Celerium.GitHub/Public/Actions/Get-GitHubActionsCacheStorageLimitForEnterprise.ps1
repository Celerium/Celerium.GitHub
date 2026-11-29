function Get-GitHubActionsCacheStorageLimitForEnterprise {
<#
    .SYNOPSIS
        Get GitHub Actions cache storage limit for an enterprise

    .DESCRIPTION
        The Get-GitHubActionsCacheStorageLimitForEnterprise cmdlet invokes the GET method of the /enterprises/{enterprise}/actions/cache/storage-limit endpoint (Get GitHub Actions cache storage limit for an enterprise)

        Gets GitHub Actions cache storage limit for an enterprise. All organizations and repositories under this
        enterprise may not set a higher cache storage limit.

        OAuth tokens and personal access tokens (classic) need the 'admin:enterprise' scope to use this endpoint.

        Endpoint: GET /enterprises/{enterprise}/actions/cache/storage-limit
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsCacheStorageLimitForEnterprise -Enterprise '<enterprise>'

        Invokes GET /enterprises/{enterprise}/actions/cache/storage-limit

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-actions-cache-storage-limit-for-enterprise
        Category: actions / cache
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-storage-limit-for-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCacheStorageLimitForEnterprise.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsCacheStorageLimitForEnterprise')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/enterprises/{enterprise}/actions/cache/storage-limit'
            OperationId = 'actions/get-actions-cache-storage-limit-for-enterprise'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
