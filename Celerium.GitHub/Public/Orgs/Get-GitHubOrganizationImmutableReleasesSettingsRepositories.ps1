function Get-GitHubOrganizationImmutableReleasesSettingsRepositories {
<#
    .SYNOPSIS
        List selected repositories for immutable releases enforcement

    .DESCRIPTION
        The Get-GitHubOrganizationImmutableReleasesSettingsRepositories cmdlet invokes the GET method of the /orgs/{org}/settings/immutable-releases/repositories endpoint (List selected repositories for immutable releases enforcement)

        List all of the repositories that have been selected for immutable releases enforcement in an organization.

        OAuth tokens and personal access tokens (classic) need the 'admin:org' or 'repo' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/settings/immutable-releases/repositories
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationImmutableReleasesSettingsRepositories -Org 'github'

        Invokes GET /orgs/{org}/settings/immutable-releases/repositories

    .EXAMPLE
        Get-GitHubOrganizationImmutableReleasesSettingsRepositories -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/get-immutable-releases-settings-repositories
        Category: orgs / orgs

    .LINK
        https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-selected-repositories-for-immutable-releases-enforcement
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationImmutableReleasesSettingsRepositories.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationImmutableReleasesSettingsRepositories')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$Page,

        [long]$PerPage,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Page = 'page'; PerPage = 'per_page' }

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
            Path        = '/orgs/{org}/settings/immutable-releases/repositories'
            OperationId = 'orgs/get-immutable-releases-settings-repositories'
            PathParameters = $PathValues
            PaginationProperty = 'repositories'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
