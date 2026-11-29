function Get-GitHubBillingAllBudgetsOrg {
<#
    .SYNOPSIS
        Get all budgets for an organization

    .DESCRIPTION
        The Get-GitHubBillingAllBudgetsOrg cmdlet invokes the GET method of the /organizations/{org}/settings/billing/budgets endpoint (Get all budgets for an organization)

        Gets all budgets for an organization. The authenticated user must be an organization admin or billing manager.
        Each page returns up to 100 budgets.

        Endpoint: GET /organizations/{org}/settings/billing/budgets
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Page
        The page number of the results to fetch.

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 100).

        Query parameter [ per_page ]

        Default value: 10

    .PARAMETER Scope
        Filter budgets by scope type.

        - 'organization': Budgets scoped to the organization.
        - 'repository': Budgets scoped to a repository.
        - 'multi_user_customer': Universal budgets that apply to all users in the organization.
        - 'user': Budgets scoped to an individual user.

        Query parameter [ scope ]

        Allowed values:
        'enterprise', 'organization', 'repository', 'cost_center', 'multi_user_customer', 'user'

    .PARAMETER User
        Filter consumed amount details for budgets by the specified user login.

        Query parameter [ user ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubBillingAllBudgetsOrg -Org 'github'

        Invokes GET /organizations/{org}/settings/billing/budgets

    .EXAMPLE
        Get-GitHubBillingAllBudgetsOrg -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: billing/get-all-budgets-org
        Category: billing / budgets

    .LINK
        https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#get-all-budgets-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingAllBudgetsOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHBillingAllBudgetsOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$Page,

        [long]$PerPage,

        [ValidateSet('enterprise', 'organization', 'repository', 'cost_center', 'multi_user_customer', 'user')]
        [string]$Scope,

        [string]$User,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Page = 'page'; PerPage = 'per_page'; Scope = 'scope'; User = 'user' }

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
            Path        = '/organizations/{org}/settings/billing/budgets'
            OperationId = 'billing/get-all-budgets-org'
            PathParameters = $PathValues
            PaginationProperty = 'budgets'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
