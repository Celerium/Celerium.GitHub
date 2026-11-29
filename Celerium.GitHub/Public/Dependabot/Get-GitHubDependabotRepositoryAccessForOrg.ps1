function Get-GitHubDependabotRepositoryAccessForOrg {
<#
    .SYNOPSIS
        Lists the repositories Dependabot can access in an organization

    .DESCRIPTION
        The Get-GitHubDependabotRepositoryAccessForOrg cmdlet invokes the GET method of the /orgs/{org}/dependabot/repository-access endpoint (Lists the repositories Dependabot can access in an organization)

        Lists repositories that organization admins have allowed Dependabot to access when updating dependencies.
        [!NOTE]
        This operation supports both server-to-server and user-to-server access.
        Unauthorized users will not see the existence of this endpoint.

        Endpoint: GET /orgs/{org}/dependabot/repository-access
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Page
        The page number of results to fetch.

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        Number of results per page.

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubDependabotRepositoryAccessForOrg -Org 'github'

        Invokes GET /orgs/{org}/dependabot/repository-access

    .EXAMPLE
        Get-GitHubDependabotRepositoryAccessForOrg -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/repository-access-for-org
        Category: dependabot / repository-access

    .LINK
        https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#lists-the-repositories-dependabot-can-access-in-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryAccessForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependabotRepositoryAccessForOrg')]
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
            Path        = '/orgs/{org}/dependabot/repository-access'
            OperationId = 'dependabot/repository-access-for-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
