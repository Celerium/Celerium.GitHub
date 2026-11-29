function Set-GitHubBillingBudgetOrg {
<#
    .SYNOPSIS
        Update a budget for an organization

    .DESCRIPTION
        The Set-GitHubBillingBudgetOrg cmdlet invokes the PATCH method of the /organizations/{org}/settings/billing/budgets/{budget_id} endpoint (Update a budget for an organization)

        Updates an existing budget for an organization. The authenticated user must be an organization admin or billing manager.

        Endpoint: PATCH /organizations/{org}/settings/billing/budgets/{budget_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER BudgetId
        The ID corresponding to the budget.

        Path parameter [ budget_id ]

    .PARAMETER BudgetAmount
        The budget amount in whole dollars. For license-based products, this represents the number of licenses.

        Body property [ budget_amount ]

    .PARAMETER PreventFurtherUsage
        Whether to prevent additional spending once the budget is exceeded. For budgets with 'user' or 'multi_user_customer' scope, this must remain 'true'.

        Body property [ prevent_further_usage ]

    .PARAMETER BudgetAlerting
        The budget_alerting value of the request

        Body property [ budget_alerting ]

    .PARAMETER ExpiresAt
        The date the budget will expire in 'YYYY-MM-DD' format. Only dates in the future are accepted.
        If not set, the budget will not expire. Setting to 'null' or '0' will remove the expiration date from a budget if set.

        Only supported for existing user-scoped budgets.

        Body property [ expires_at ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubBillingBudgetOrg -Org 'github' -BudgetId '<budget_id>'

        Invokes PATCH /organizations/{org}/settings/billing/budgets/{budget_id}

    .EXAMPLE
        Set-GitHubBillingBudgetOrg -Org 'github' -BudgetId '<budget_id>' -Body @{ budget_amount = 10 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: billing/update-budget-org
        Category: billing / budgets
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#update-a-budget-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Billing/Set-GitHubBillingBudgetOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetBillingBudgetOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$BudgetId,

        [long]$BudgetAmount,

        [switch]$PreventFurtherUsage,

        [object]$BudgetAlerting,

        [object]$ExpiresAt,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; BudgetId = 'budget_id' }
        $BodyMap = @{ BudgetAmount = 'budget_amount'; PreventFurtherUsage = 'prevent_further_usage'; BudgetAlerting = 'budget_alerting'; ExpiresAt = 'expires_at' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PATCH'
            Path        = '/organizations/{org}/settings/billing/budgets/{budget_id}'
            OperationId = 'billing/update-budget-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a budget for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
