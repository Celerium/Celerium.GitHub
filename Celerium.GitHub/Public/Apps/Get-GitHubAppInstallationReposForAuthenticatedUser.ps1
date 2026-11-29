function Get-GitHubAppInstallationReposForAuthenticatedUser {
<#
    .SYNOPSIS
        List repositories accessible to the user access token

    .DESCRIPTION
        The Get-GitHubAppInstallationReposForAuthenticatedUser cmdlet invokes the GET method of the /user/installations/{installation_id}/repositories endpoint (List repositories accessible to the user access token)

        List repositories that the authenticated user has explicit permission (':read', ':write', or ':admin') to access for an installation.

        The authenticated user has explicit permission to access repositories they own, repositories where they are a collaborator, and repositories that they can access through an organization membership.

        The access the user has to each repository is included in the hash under the 'permissions' key.

        Endpoint: GET /user/installations/{installation_id}/repositories
        API version: 2026-03-10

    .PARAMETER InstallationId
        The unique identifier of the installation.

        Path parameter [ installation_id ]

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
        Get-GitHubAppInstallationReposForAuthenticatedUser -InstallationId 1

        Invokes GET /user/installations/{installation_id}/repositories

    .EXAMPLE
        Get-GitHubAppInstallationReposForAuthenticatedUser -InstallationId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/list-installation-repos-for-authenticated-user
        Category: apps / installations
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#list-repositories-accessible-to-the-user-access-token
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppInstallationReposForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppInstallationReposForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$InstallationId,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ InstallationId = 'installation_id' }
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
            Path        = '/user/installations/{installation_id}/repositories'
            OperationId = 'apps/list-installation-repos-for-authenticated-user'
            PathParameters = $PathValues
            PaginationProperty = 'repositories'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
