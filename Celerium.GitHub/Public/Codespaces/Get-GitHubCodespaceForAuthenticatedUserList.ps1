function Get-GitHubCodespaceForAuthenticatedUserList {
<#
    .SYNOPSIS
        List codespaces for the authenticated user

    .DESCRIPTION
        The Get-GitHubCodespaceForAuthenticatedUserList cmdlet invokes the GET method of the /user/codespaces endpoint (List codespaces for the authenticated user)

        Lists the authenticated user's codespaces.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: GET /user/codespaces
        API version: 2026-03-10

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER RepositoryId
        ID of the Repository to filter on

        Query parameter [ repository_id ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodespaceForAuthenticatedUserList

        Invokes GET /user/codespaces

    .EXAMPLE
        Get-GitHubCodespaceForAuthenticatedUserList -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/list-for-authenticated-user
        Category: codespaces / codespaces
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#list-codespaces-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceForAuthenticatedUserList.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodespaceForAuthenticatedUserList')]
    param (
        [long]$PerPage,

        [long]$Page,

        [long]$RepositoryId,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ PerPage = 'per_page'; Page = 'page'; RepositoryId = 'repository_id' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/codespaces'
            OperationId = 'codespaces/list-for-authenticated-user'
            PaginationProperty = 'codespaces'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
