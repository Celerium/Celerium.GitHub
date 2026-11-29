function Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues {
<#
    .SYNOPSIS
        List custom property values for organization repositories

    .DESCRIPTION
        The Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues cmdlet invokes the GET method of the /orgs/{org}/properties/values endpoint (List custom property values for organization repositories)

        Lists organization repositories with all of their custom property values.
        Organization members can read these properties.

        Endpoint: GET /orgs/{org}/properties/values
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER RepositoryQuery
        Finds repositories in the organization with a query containing one or more search keywords and qualifiers. Qualifiers allow you to limit your search to specific areas of GitHub. The REST API supports the same qualifiers as the web interface for GitHub. To learn more about the format of the query, see Constructing a search query (https://docs.github.com/rest/search/search#constructing-a-search-query). See "Searching for repositories (https://docs.github.com/articles/searching-for-repositories/)" for a detailed list of qualifiers.

        Query parameter [ repository_query ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues -Org 'github'

        Invokes GET /orgs/{org}/properties/values

    .EXAMPLE
        Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/custom-properties-for-repos-get-organization-values
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#list-custom-property-values-for-organization-repositories
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationCustomPropertiesForReposGetOrganizationValues.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationCustomPropertiesForReposGetOrganizationValues')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$PerPage,

        [long]$Page,

        [string]$RepositoryQuery,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page'; RepositoryQuery = 'repository_query' }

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
            Path        = '/orgs/{org}/properties/values'
            OperationId = 'orgs/custom-properties-for-repos-get-organization-values'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
