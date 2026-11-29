function Get-GitHubActionsSelectedRepositoriesSelfHostedRunnersOrganization {
<#
    .SYNOPSIS
        List repositories allowed to use self-hosted runners in an organization

    .DESCRIPTION
        The Get-GitHubActionsSelectedRepositoriesSelfHostedRunnersOrganization cmdlet invokes the GET method of the /orgs/{org}/actions/permissions/self-hosted-runners/repositories endpoint (List repositories allowed to use self-hosted runners in an organization)

        Lists repositories that are allowed to use self-hosted runners in an organization.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope or the "Actions policies" fine-grained permission to use this endpoint.

        Endpoint: GET /orgs/{org}/actions/permissions/self-hosted-runners/repositories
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

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsSelectedRepositoriesSelfHostedRunnersOrganization -Org 'github'

        Invokes GET /orgs/{org}/actions/permissions/self-hosted-runners/repositories

    .EXAMPLE
        Get-GitHubActionsSelectedRepositoriesSelfHostedRunnersOrganization -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/list-selected-repositories-self-hosted-runners-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#list-repositories-allowed-to-use-self-hosted-runners-in-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsSelectedRepositoriesSelfHostedRunnersOrganization.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsSelectedRepositoriesSelfHostedRunnersOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/orgs/{org}/actions/permissions/self-hosted-runners/repositories'
            OperationId = 'actions/list-selected-repositories-self-hosted-runners-organization'
            PathParameters = $PathValues
            PaginationProperty = 'repositories'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
