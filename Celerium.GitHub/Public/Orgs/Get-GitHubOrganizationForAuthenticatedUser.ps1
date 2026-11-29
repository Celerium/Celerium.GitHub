function Get-GitHubOrganizationForAuthenticatedUser {
<#
    .SYNOPSIS
        List organizations for the authenticated user

    .DESCRIPTION
        The Get-GitHubOrganizationForAuthenticatedUser cmdlet invokes the GET method of the /user/orgs endpoint (List organizations for the authenticated user)

        List organizations for the authenticated user.

        For OAuth app tokens and personal access tokens (classic), this endpoint only lists organizations that your authorization allows you to operate on in some way (e.g., you can list teams with 'read:org' scope, you can publicize your organization membership with 'user' scope, etc.). Therefore, this API requires at least 'user' or 'read:org' scope for OAuth app tokens and personal access tokens (classic). Requests with insufficient scope will receive a '403 Forbidden' response.
        [!NOTE]
        Requests using a fine-grained access token will receive a '200 Success' response with an empty list.

        Endpoint: GET /user/orgs
        API version: 2026-03-10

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
        Get-GitHubOrganizationForAuthenticatedUser

        Invokes GET /user/orgs

    .EXAMPLE
        Get-GitHubOrganizationForAuthenticatedUser -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-for-authenticated-user
        Category: orgs / orgs
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#list-organizations-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationForAuthenticatedUser')]
    param (
        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/orgs'
            OperationId = 'orgs/list-for-authenticated-user'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
