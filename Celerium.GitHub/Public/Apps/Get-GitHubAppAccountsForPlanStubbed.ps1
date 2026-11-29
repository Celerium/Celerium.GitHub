function Get-GitHubAppAccountsForPlanStubbed {
<#
    .SYNOPSIS
        List accounts for a plan (stubbed)

    .DESCRIPTION
        The Get-GitHubAppAccountsForPlanStubbed cmdlet invokes the GET method of the /marketplace_listing/stubbed/plans/{plan_id}/accounts endpoint (List accounts for a plan (stubbed))

        Returns repository and organization accounts associated with the specified plan, including free plans. For per-seat pricing, you see the list of accounts that have purchased the plan, including the number of seats purchased. When someone submits a plan change that won't be processed until the end of their billing cycle, you will also see the upcoming pending change.

        GitHub Apps must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint. OAuth apps must use basic authentication (https://docs.github.com/rest/authentication/authenticating-to-the-rest-api#using-basic-authentication) with their client ID and client secret to access this endpoint.

        Endpoint: GET /marketplace_listing/stubbed/plans/{plan_id}/accounts
        API version: 2026-03-10

    .PARAMETER PlanId
        The unique identifier of the plan.

        Path parameter [ plan_id ]

    .PARAMETER Sort
        The property to sort the results by.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated'

    .PARAMETER Direction
        To return the oldest accounts first, set to 'asc'. Ignored without the 'sort' parameter.

        Query parameter [ direction ]

        Allowed values:
        'asc', 'desc'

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
        Get-GitHubAppAccountsForPlanStubbed -PlanId 1

        Invokes GET /marketplace_listing/stubbed/plans/{plan_id}/accounts

    .EXAMPLE
        Get-GitHubAppAccountsForPlanStubbed -PlanId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/list-accounts-for-plan-stubbed
        Category: apps / marketplace
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#list-accounts-for-a-plan-stubbed
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppAccountsForPlanStubbed.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppAccountsForPlanStubbed')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$PlanId,

        [ValidateSet('created', 'updated')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ PlanId = 'plan_id' }
        $QueryMap = @{ Sort = 'sort'; Direction = 'direction'; PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/marketplace_listing/stubbed/plans/{plan_id}/accounts'
            OperationId = 'apps/list-accounts-for-plan-stubbed'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
