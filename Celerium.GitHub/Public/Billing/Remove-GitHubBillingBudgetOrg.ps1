function Remove-GitHubBillingBudgetOrg {
<#
    .SYNOPSIS
        Delete a budget for an organization

    .DESCRIPTION
        The Remove-GitHubBillingBudgetOrg cmdlet invokes the DELETE method of the /organizations/{org}/settings/billing/budgets/{budget_id} endpoint (Delete a budget for an organization)

        Deletes a budget by ID for an organization. The authenticated user must be an organization admin or billing manager.

        Endpoint: DELETE /organizations/{org}/settings/billing/budgets/{budget_id}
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
        Remove-GitHubBillingBudgetOrg -Org 'github' -BudgetId '<budget_id>'

        Invokes DELETE /organizations/{org}/settings/billing/budgets/{budget_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: billing/delete-budget-org
        Category: billing / budgets

    .LINK
        https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#delete-a-budget-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Billing/Remove-GitHubBillingBudgetOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveBillingBudgetOrg')]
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
            Method      = 'DELETE'
            Path        = '/organizations/{org}/settings/billing/budgets/{budget_id}'
            OperationId = 'billing/delete-budget-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a budget for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
