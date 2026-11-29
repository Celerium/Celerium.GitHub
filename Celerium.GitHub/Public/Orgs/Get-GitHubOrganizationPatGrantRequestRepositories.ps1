function Get-GitHubOrganizationPatGrantRequestRepositories {
<#
    .SYNOPSIS
        List repositories requested to be accessed by a fine-grained personal access token

    .DESCRIPTION
        The Get-GitHubOrganizationPatGrantRequestRepositories cmdlet invokes the GET method of the /orgs/{org}/personal-access-token-requests/{pat_request_id}/repositories endpoint (List repositories requested to be accessed by a fine-grained personal access token)

        Lists the repositories a fine-grained personal access token request is requesting access to.

        Only GitHub Apps can use this endpoint.

        Endpoint: GET /orgs/{org}/personal-access-token-requests/{pat_request_id}/repositories
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PatRequestId
        Unique identifier of the request for access via fine-grained personal access token.

        Path parameter [ pat_request_id ]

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
        Get-GitHubOrganizationPatGrantRequestRepositories -Org 'github' -PatRequestId 1

        Invokes GET /orgs/{org}/personal-access-token-requests/{pat_request_id}/repositories

    .EXAMPLE
        Get-GitHubOrganizationPatGrantRequestRepositories -Org 'github' -PatRequestId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-pat-grant-request-repositories
        Category: orgs / personal-access-tokens

    .LINK
        https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#list-repositories-requested-to-be-accessed-by-a-fine-grained-personal-access-token
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationPatGrantRequestRepositories.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationPatGrantRequestRepositories')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$PatRequestId,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; PatRequestId = 'pat_request_id' }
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
            Path        = '/orgs/{org}/personal-access-token-requests/{pat_request_id}/repositories'
            OperationId = 'orgs/list-pat-grant-request-repositories'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
