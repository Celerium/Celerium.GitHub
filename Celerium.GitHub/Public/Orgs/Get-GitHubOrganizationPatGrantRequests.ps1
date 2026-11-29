function Get-GitHubOrganizationPatGrantRequests {
<#
    .SYNOPSIS
        List requests to access organization resources with fine-grained personal access tokens

    .DESCRIPTION
        The Get-GitHubOrganizationPatGrantRequests cmdlet invokes the GET method of the /orgs/{org}/personal-access-token-requests endpoint (List requests to access organization resources with fine-grained personal access tokens)

        Lists requests from organization members to access organization resources with a fine-grained personal access token.

        Only GitHub Apps can use this endpoint.

        Endpoint: GET /orgs/{org}/personal-access-token-requests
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

    .PARAMETER Sort
        The property by which to sort the results.

        Query parameter [ sort ]

        Default value: created_at

        Allowed values:
        'created_at'

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER Owner
        A list of owner usernames to use to filter the results.

        Query parameter [ owner ]

    .PARAMETER Repository
        The name of the repository to use to filter the results.

        Query parameter [ repository ]

    .PARAMETER Permission
        The permission to use to filter the results.

        Query parameter [ permission ]

    .PARAMETER LastUsedBefore
        Only show fine-grained personal access tokens used before the given time. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ last_used_before ]

    .PARAMETER LastUsedAfter
        Only show fine-grained personal access tokens used after the given time. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Query parameter [ last_used_after ]

    .PARAMETER TokenId
        The ID of the token

        Query parameter [ token_id ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationPatGrantRequests -Org 'github'

        Invokes GET /orgs/{org}/personal-access-token-requests

    .EXAMPLE
        Get-GitHubOrganizationPatGrantRequests -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-pat-grant-requests
        Category: orgs / personal-access-tokens

    .LINK
        https://docs.github.com/rest/orgs/personal-access-tokens?apiVersion=2026-03-10#list-requests-to-access-organization-resources-with-fine-grained-personal-access-tokens
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationPatGrantRequests.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationPatGrantRequests')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$PerPage,

        [long]$Page,

        [ValidateSet('created_at')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [string[]]$Owner,

        [string]$Repository,

        [string]$Permission,

        [datetime]$LastUsedBefore,

        [datetime]$LastUsedAfter,

        [string[]]$TokenId,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page'; Sort = 'sort'; Direction = 'direction'; Owner = 'owner'; Repository = 'repository'; Permission = 'permission'; LastUsedBefore = 'last_used_before'; LastUsedAfter = 'last_used_after'; TokenId = 'token_id' }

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
            Path        = '/orgs/{org}/personal-access-token-requests'
            OperationId = 'orgs/list-pat-grant-requests'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
