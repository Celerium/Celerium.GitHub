function Get-GitHubBillingBudgetOrg {
<#
    .SYNOPSIS
        Get a budget by ID for an organization

    .DESCRIPTION
        The Get-GitHubBillingBudgetOrg cmdlet invokes the GET method of the /organizations/{org}/settings/billing/budgets/{budget_id} endpoint (Get a budget by ID for an organization)

        Gets a budget by ID. The authenticated user must be an organization admin or billing manager.

        Endpoint: GET /organizations/{org}/settings/billing/budgets/{budget_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER BudgetId
        The ID corresponding to the budget.

        Path parameter [ budget_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubBillingBudgetOrg -Org 'github' -BudgetId '<budget_id>'

        Invokes GET /organizations/{org}/settings/billing/budgets/{budget_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: billing/get-budget-org
        Category: billing / budgets

    .LINK
        https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#get-a-budget-by-id-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Billing/Get-GitHubBillingBudgetOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHBillingBudgetOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$BudgetId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; BudgetId = 'budget_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/organizations/{org}/settings/billing/budgets/{budget_id}'
            OperationId = 'billing/get-budget-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
