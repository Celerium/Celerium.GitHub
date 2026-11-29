function Get-GitHubAppSubscriptionPlanForAccountStubbed {
<#
    .SYNOPSIS
        Get a subscription plan for an account (stubbed)

    .DESCRIPTION
        The Get-GitHubAppSubscriptionPlanForAccountStubbed cmdlet invokes the GET method of the /marketplace_listing/stubbed/accounts/{account_id} endpoint (Get a subscription plan for an account (stubbed))

        Shows whether the user or organization account actively subscribes to a plan listed by the authenticated GitHub App. When someone submits a plan change that won't be processed until the end of their billing cycle, you will also see the upcoming pending change.

        GitHub Apps must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint. OAuth apps must use basic authentication (https://docs.github.com/rest/authentication/authenticating-to-the-rest-api#using-basic-authentication) with their client ID and client secret to access this endpoint.

        Endpoint: GET /marketplace_listing/stubbed/accounts/{account_id}
        API version: 2026-03-10

    .PARAMETER AccountId
        account_id parameter

        Path parameter [ account_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAppSubscriptionPlanForAccountStubbed -AccountId 1

        Invokes GET /marketplace_listing/stubbed/accounts/{account_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/get-subscription-plan-for-account-stubbed
        Category: apps / marketplace
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/marketplace?apiVersion=2026-03-10#get-a-subscription-plan-for-an-account-stubbed
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppSubscriptionPlanForAccountStubbed.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppSubscriptionPlanForAccountStubbed')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$AccountId,

        [string]$Accept
    )

    process {

        $PathMap = @{ AccountId = 'account_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/marketplace_listing/stubbed/accounts/{account_id}'
            OperationId = 'apps/get-subscription-plan-for-account-stubbed'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
