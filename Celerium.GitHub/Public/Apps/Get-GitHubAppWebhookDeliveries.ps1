function Get-GitHubAppWebhookDeliveries {
<#
    .SYNOPSIS
        List deliveries for an app webhook

    .DESCRIPTION
        The Get-GitHubAppWebhookDeliveries cmdlet invokes the GET method of the /app/hook/deliveries endpoint (List deliveries for an app webhook)

        Returns a list of webhook deliveries for the webhook configured for a GitHub App.

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: GET /app/hook/deliveries
        API version: 2026-03-10

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Cursor
        Used for pagination: the starting delivery from which the page of deliveries is fetched. Refer to the 'link' header for the next and previous page cursors.

        Query parameter [ cursor ]

    .PARAMETER Status
        Returns webhook deliveries filtered by delivery outcome classification based on 'status_code' range. A 'status' of 'success' returns deliveries with a 'status_code' in the 200-399 range (inclusive). A 'status' of 'failure' returns deliveries with a 'status_code' in the 400-599 range (inclusive).

        Query parameter [ status ]

        Allowed values:
        'success', 'failure'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAppWebhookDeliveries

        Invokes GET /app/hook/deliveries

    .EXAMPLE
        Get-GitHubAppWebhookDeliveries -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/list-webhook-deliveries
        Category: apps / webhooks
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#list-deliveries-for-an-app-webhook
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppWebhookDeliveries.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppWebhookDeliveries')]
    param (
        [long]$PerPage,

        [string]$Cursor,

        [ValidateSet('success', 'failure')]
        [string]$Status,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ PerPage = 'per_page'; Cursor = 'cursor'; Status = 'status' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/app/hook/deliveries'
            OperationId = 'apps/list-webhook-deliveries'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
