function New-GitHubBillingOrganizationBudget {
<#
    .SYNOPSIS
        Create a budget for an organization

    .DESCRIPTION
        The New-GitHubBillingOrganizationBudget cmdlet invokes the POST method of the /organizations/{org}/settings/billing/budgets endpoint (Create a budget for an organization)

        Creates a new budget for an organization. The authenticated user must be an
        organization admin or billing manager.

        Endpoint: POST /organizations/{org}/settings/billing/budgets
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER BudgetAmount
        The budget amount in whole dollars. For license-based products, this represents the number of licenses.

        Body property [ budget_amount ]

    .PARAMETER PreventFurtherUsage
        Whether to prevent additional spending once the budget is exceeded. For 'user' and 'multi_user_customer' scopes, this must be 'true'.

        Body property [ prevent_further_usage ]

    .PARAMETER BudgetAlerting
        The budget_alerting value of the request

        Body property [ budget_alerting ]

    .PARAMETER BudgetScope
        The scope of the budget for this organization.

        - 'organization': Apply the budget to the organization.
        - 'repository': Apply the budget to a specific repository in the organization.
        - 'multi_user_customer': Apply a universal budget to all users in the organization.
        - 'user': Apply the budget to a single user in the organization.

        'user' and 'multi_user_customer' scopes are only supported when
        'budget_product_sku' is 'ai_credits' or 'premium_requests'.

        Body property [ budget_scope ]

        Allowed values:
        'organization', 'repository', 'multi_user_customer', 'user'

    .PARAMETER BudgetEntityName
        The entity to apply the budget to. The expected value depends on 'budget_scope'.

        - 'repository': The repository name, or 'owner/repo'.
        - 'organization', 'multi_user_customer', and 'user': Not used. For 'user', set the 'user' field instead.

        Body property [ budget_entity_name ]

    .PARAMETER BudgetType
        The type of pricing model used by the budget. Determines how 'budget_product_sku' is interpreted.

        - 'BundlePricing': Covers all AI credit SKUs. Set 'budget_product_sku' to 'ai_credits'.
        - 'ProductPricing': Covers all SKUs that belong to a product. Set 'budget_product_sku' to a product such as 'actions' or 'packages'.
        - 'SkuPricing': Covers a single, specific SKU. Set 'budget_product_sku' to a SKU such as 'actions_linux'.

        Body property [ budget_type ]

        Allowed values:
        'BundlePricing'

    .PARAMETER BudgetProductSku
        A single product or SKU that will be covered in the budget

        Body property [ budget_product_sku ]

    .PARAMETER User
        The username of the user for 'user' scope budgets. This field is required when 'budget_scope' is 'user'.

    .PARAMETER ExpiresAt
        The date the budget will expire in 'YYYY-MM-DD' format. Only dates in the future are accepted.
        If not provided, the budget will not expire.

        Only supported for budgets with 'budget_scope' of 'user'

        Body property [ expires_at ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubBillingOrganizationBudget -Org 'github'

        Invokes POST /organizations/{org}/settings/billing/budgets

    .EXAMPLE
        New-GitHubBillingOrganizationBudget -Org 'github' -Body @{ budget_amount = 500 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: billing/create-organization-budget
        Category: billing / budgets

    .LINK
        https://docs.github.com/rest/billing/budgets?apiVersion=2026-03-10#create-a-budget-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Billing/New-GitHubBillingOrganizationBudget.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewBillingOrganizationBudget')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [long]$BudgetAmount,

        [switch]$PreventFurtherUsage,

        [object]$BudgetAlerting,

        [ValidateSet('organization', 'repository', 'multi_user_customer', 'user')]
        [string]$BudgetScope,

        [string]$BudgetEntityName,

        [ValidateSet('BundlePricing')]
        [string]$BudgetType,

        [string]$BudgetProductSku,

        [string]$User,

        [string]$ExpiresAt,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ BudgetAmount = 'budget_amount'; PreventFurtherUsage = 'prevent_further_usage'; BudgetAlerting = 'budget_alerting'; BudgetScope = 'budget_scope'; BudgetEntityName = 'budget_entity_name'; BudgetType = 'budget_type'; BudgetProductSku = 'budget_product_sku'; User = 'user'; ExpiresAt = 'expires_at' }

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
            Method      = 'POST'
            Path        = '/organizations/{org}/settings/billing/budgets'
            OperationId = 'billing/create-organization-budget'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a budget for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
