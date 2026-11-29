function Get-GitHubUser {
<#
    .SYNOPSIS
        List users

    .DESCRIPTION
        The Get-GitHubUser cmdlet invokes the GET method of the /users endpoint (List users)

        Lists all users, in the order that they signed up on GitHub. This list includes personal user accounts and organization accounts.

        Note: Pagination is powered exclusively by the 'since' parameter. Use the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers) to get the URL for the next page of users.

        Endpoint: GET /users
        API version: 2026-03-10

    .PARAMETER Since
        A user ID. Only return users with an ID greater than this ID.

        Query parameter [ since ]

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
        Get-GitHubUser

        Invokes GET /users

    .EXAMPLE
        Get-GitHubUser -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/list
        Category: users / users

    .LINK
        https://docs.github.com/rest/users/users?apiVersion=2026-03-10#list-users
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUser')]
    param (
        [long]$Since,

        [long]$PerPage,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ Since = 'since'; PerPage = 'per_page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/users'
            OperationId = 'users/list'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
