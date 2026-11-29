function Get-GitHubDependabotRepositoryAccessForEnterprise {
<#
    .SYNOPSIS
        Lists the repositories Dependabot can access in an enterprise

    .DESCRIPTION
        The Get-GitHubDependabotRepositoryAccessForEnterprise cmdlet invokes the GET method of the /enterprises/{enterprise}/dependabot/repository-access endpoint (Lists the repositories Dependabot can access in an enterprise)

        Lists repositories that enterprise admins have allowed Dependabot to access when updating dependencies across organizations in the enterprise.

        The authenticated user must be an enterprise owner to use this endpoint.

        Endpoint: GET /enterprises/{enterprise}/dependabot/repository-access
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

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
        Get-GitHubDependabotRepositoryAccessForEnterprise -Enterprise '<enterprise>'

        Invokes GET /enterprises/{enterprise}/dependabot/repository-access

    .EXAMPLE
        Get-GitHubDependabotRepositoryAccessForEnterprise -Enterprise '<enterprise>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/repository-access-for-enterprise
        Category: dependabot / repository-access
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#lists-the-repositories-dependabot-can-access-in-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryAccessForEnterprise.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependabotRepositoryAccessForEnterprise')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [long]$Page,

        [long]$PerPage,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }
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
            Path        = '/enterprises/{enterprise}/dependabot/repository-access'
            OperationId = 'dependabot/repository-access-for-enterprise'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
