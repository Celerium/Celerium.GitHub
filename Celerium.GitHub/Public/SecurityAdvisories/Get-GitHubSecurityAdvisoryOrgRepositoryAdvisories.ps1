function Get-GitHubSecurityAdvisoryOrgRepositoryAdvisories {
<#
    .SYNOPSIS
        List repository security advisories for an organization

    .DESCRIPTION
        The Get-GitHubSecurityAdvisoryOrgRepositoryAdvisories cmdlet invokes the GET method of the /orgs/{org}/security-advisories endpoint (List repository security advisories for an organization)

        Lists repository security advisories for an organization.

        The authenticated user must be an owner or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repository_advisories:write' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/security-advisories
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER Sort
        The property to sort the results by.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated', 'published'

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results before this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results after this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ after ]

    .PARAMETER PerPage
        The number of advisories to return per page. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER State
        Filter by the state of the repository advisories. Only advisories of this state will be returned.

        Query parameter [ state ]

        Allowed values:
        'triage', 'draft', 'published', 'closed'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecurityAdvisoryOrgRepositoryAdvisories -Org 'github'

        Invokes GET /orgs/{org}/security-advisories

    .EXAMPLE
        Get-GitHubSecurityAdvisoryOrgRepositoryAdvisories -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/list-org-repository-advisories
        Category: security-advisories / repository-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#list-repository-security-advisories-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryOrgRepositoryAdvisories.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecurityAdvisoryOrgRepositoryAdvisories')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [ValidateSet('created', 'updated', 'published')]
        [string]$Sort,

        [string]$Before,

        [string]$After,

        [long]$PerPage,

        [ValidateSet('triage', 'draft', 'published', 'closed')]
        [string]$State,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Direction = 'direction'; Sort = 'sort'; Before = 'before'; After = 'after'; PerPage = 'per_page'; State = 'state' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/security-advisories'
            OperationId = 'security-advisories/list-org-repository-advisories'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
