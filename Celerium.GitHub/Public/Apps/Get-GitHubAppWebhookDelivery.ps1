function Get-GitHubAppWebhookDelivery {
<#
    .SYNOPSIS
        Get a delivery for an app webhook

    .DESCRIPTION
        The Get-GitHubAppWebhookDelivery cmdlet invokes the GET method of the /app/hook/deliveries/{delivery_id} endpoint (Get a delivery for an app webhook)

        Returns a delivery for the webhook configured for a GitHub App.

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: GET /app/hook/deliveries/{delivery_id}
        API version: 2026-03-10

    .PARAMETER DeliveryId
        The delivery_id value of the request

        Path parameter [ delivery_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAppWebhookDelivery -DeliveryId 1

        Invokes GET /app/hook/deliveries/{delivery_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/get-webhook-delivery
        Category: apps / webhooks
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#get-a-delivery-for-an-app-webhook
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppWebhookDelivery.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppWebhookDelivery')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$DeliveryId,

        [string]$Accept
    )

    process {

        $PathMap = @{ DeliveryId = 'delivery_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/app/hook/deliveries/{delivery_id}'
            OperationId = 'apps/get-webhook-delivery'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
