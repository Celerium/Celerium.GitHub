function Get-GitHubSecurityAdvisoryRepositoryAdvisories {
<#
    .SYNOPSIS
        List repository security advisories

    .DESCRIPTION
        The Get-GitHubSecurityAdvisoryRepositoryAdvisories cmdlet invokes the GET method of the /repos/{owner}/{repo}/security-advisories endpoint (List repository security advisories)

        Lists security advisories in a repository.

        The authenticated user can access unpublished security advisories from a repository if they are a security manager or administrator of that repository, or if they are a collaborator on any security advisory.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repository_advisories:read' scope to to get a published security advisory in a private repository, or any unpublished security advisory that the authenticated user has access to.

        Endpoint: GET /repos/{owner}/{repo}/security-advisories
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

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
        Filter by state of the repository advisories. Only advisories of this state will be returned.

        Query parameter [ state ]

        Allowed values:
        'triage', 'draft', 'published', 'closed'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecurityAdvisoryRepositoryAdvisories -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/security-advisories

    .EXAMPLE
        Get-GitHubSecurityAdvisoryRepositoryAdvisories -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/list-repository-advisories
        Category: security-advisories / repository-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#list-repository-security-advisories
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryRepositoryAdvisories.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecurityAdvisoryRepositoryAdvisories')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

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

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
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
            Path        = '/repos/{owner}/{repo}/security-advisories'
            OperationId = 'security-advisories/list-repository-advisories'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
