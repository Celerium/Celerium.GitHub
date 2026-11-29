function New-GitHubAppRedeliverWebhookDelivery {
<#
    .SYNOPSIS
        Redeliver a delivery for an app webhook

    .DESCRIPTION
        The New-GitHubAppRedeliverWebhookDelivery cmdlet invokes the POST method of the /app/hook/deliveries/{delivery_id}/attempts endpoint (Redeliver a delivery for an app webhook)

        Redeliver a delivery for the webhook configured for a GitHub App.

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: POST /app/hook/deliveries/{delivery_id}/attempts
        API version: 2026-03-10

    .PARAMETER DeliveryId
        The delivery_id value of the request

        Path parameter [ delivery_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubAppRedeliverWebhookDelivery -DeliveryId 1

        Invokes POST /app/hook/deliveries/{delivery_id}/attempts

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/redeliver-webhook-delivery
        Category: apps / webhooks
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#redeliver-a-delivery-for-an-app-webhook
        https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppRedeliverWebhookDelivery.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewAppRedeliverWebhookDelivery')]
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
            Method      = 'POST'
            Path        = '/app/hook/deliveries/{delivery_id}/attempts'
            OperationId = 'apps/redeliver-webhook-delivery'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Redeliver a delivery for an app webhook')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
