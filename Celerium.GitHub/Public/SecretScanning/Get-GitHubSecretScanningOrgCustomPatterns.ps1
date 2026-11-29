function Get-GitHubSecretScanningOrgCustomPatterns {
<#
    .SYNOPSIS
        List organization custom patterns

    .DESCRIPTION
        The Get-GitHubSecretScanningOrgCustomPatterns cmdlet invokes the GET method of the /orgs/{org}/secret-scanning/custom-patterns endpoint (List organization custom patterns)

        Lists secret scanning custom patterns for an organization.

        Personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/secret-scanning/custom-patterns
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER State
        Filter custom patterns by state. When absent, returns patterns in all states.

        Query parameter [ state ]

        Allowed values:
        'published', 'unpublished'

    .PARAMETER PushProtection
        Filter custom patterns by whether push protection is enabled. When absent, returns patterns regardless of push protection status.

        Query parameter [ push_protection ]

        Allowed values:
        'enabled', 'disabled'

    .PARAMETER Sort
        The property to sort the results by.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated', 'name'

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results before this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results after this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ after ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecretScanningOrgCustomPatterns -Org 'github'

        Invokes GET /orgs/{org}/secret-scanning/custom-patterns

    .EXAMPLE
        Get-GitHubSecretScanningOrgCustomPatterns -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/list-org-custom-patterns
        Category: secret-scanning / custom-patterns

    .LINK
        https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#list-organization-custom-patterns
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningOrgCustomPatterns.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecretScanningOrgCustomPatterns')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [ValidateSet('published', 'unpublished')]
        [string]$State,

        [ValidateSet('enabled', 'disabled')]
        [string]$PushProtection,

        [ValidateSet('created', 'updated', 'name')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [string]$Before,

        [string]$After,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ State = 'state'; PushProtection = 'push_protection'; Sort = 'sort'; Direction = 'direction'; Before = 'before'; After = 'after' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/secret-scanning/custom-patterns'
            OperationId = 'secret-scanning/list-org-custom-patterns'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
