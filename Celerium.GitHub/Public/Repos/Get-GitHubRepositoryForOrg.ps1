function Get-GitHubRepositoryForOrg {
<#
    .SYNOPSIS
        List organization repositories

    .DESCRIPTION
        The Get-GitHubRepositoryForOrg cmdlet invokes the GET method of the /orgs/{org}/repos endpoint (List organization repositories)

        Lists repositories for the specified organization.
        [!NOTE]
        In order to see the 'security_and_analysis' block for a repository you must have admin permissions for the repository or be an owner or security manager for the organization that owns the repository. For more information, see "Managing security managers in your organization (https://docs.github.com/organizations/managing-peoples-access-to-your-organization-with-roles/managing-security-managers-in-your-organization)."

        Endpoint: GET /orgs/{org}/repos
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Type
        Specifies the types of repositories you want returned.

        Query parameter [ type ]

        Default value: all

        Allowed values:
        'all', 'public', 'private', 'forks', 'sources', 'member'

    .PARAMETER Sort
        The property to sort the results by.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated', 'pushed', 'full_name'

    .PARAMETER Direction
        The order to sort by. Default: 'asc' when using 'full_name', otherwise 'desc'.

        Query parameter [ direction ]

        Allowed values:
        'asc', 'desc'

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryForOrg -Org 'github'

        Invokes GET /orgs/{org}/repos

    .EXAMPLE
        Get-GitHubRepositoryForOrg -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-for-org
        Category: repos / repos

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-organization-repositories
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [ValidateSet('all', 'public', 'private', 'forks', 'sources', 'member')]
        [string]$Type,

        [ValidateSet('created', 'updated', 'pushed', 'full_name')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Type = 'type'; Sort = 'sort'; Direction = 'direction'; PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/orgs/{org}/repos'
            OperationId = 'repos/list-for-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
