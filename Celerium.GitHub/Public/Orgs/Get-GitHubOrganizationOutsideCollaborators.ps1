function Get-GitHubOrganizationOutsideCollaborators {
<#
    .SYNOPSIS
        List outside collaborators for an organization

    .DESCRIPTION
        The Get-GitHubOrganizationOutsideCollaborators cmdlet invokes the GET method of the /orgs/{org}/outside_collaborators endpoint (List outside collaborators for an organization)

        List all users who are outside collaborators of an organization.

        Endpoint: GET /orgs/{org}/outside_collaborators
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Filter
        Filter the list of outside collaborators. '2fa_disabled' means that only outside collaborators without two-factor authentication (https://github.com/blog/1614-two-factor-authentication) enabled will be returned. '2fa_insecure' means that only outside collaborators with insecure 2FA methods (https://docs.github.com/organizations/keeping-your-organization-secure/managing-two-factor-authentication-for-your-organization/requiring-two-factor-authentication-in-your-organization#requiring-secure-methods-of-two-factor-authentication-in-your-organization) will be returned.

        Query parameter [ filter ]

        Default value: all

        Allowed values:
        '2fa_disabled', '2fa_insecure', 'all'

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
        Get-GitHubOrganizationOutsideCollaborators -Org 'github'

        Invokes GET /orgs/{org}/outside_collaborators

    .EXAMPLE
        Get-GitHubOrganizationOutsideCollaborators -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-outside-collaborators
        Category: orgs / outside-collaborators

    .LINK
        https://docs.github.com/rest/orgs/outside-collaborators?apiVersion=2026-03-10#list-outside-collaborators-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationOutsideCollaborators.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationOutsideCollaborators')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [ValidateSet('2fa_disabled', '2fa_insecure', 'all')]
        [string]$Filter,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Filter = 'filter'; PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/orgs/{org}/outside_collaborators'
            OperationId = 'orgs/list-outside-collaborators'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
