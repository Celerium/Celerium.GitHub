function New-GitHubOrganizationRedeliverWebhookDelivery {
<#
    .SYNOPSIS
        Redeliver a delivery for an organization webhook

    .DESCRIPTION
        The New-GitHubOrganizationRedeliverWebhookDelivery cmdlet invokes the POST method of the /orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}/attempts endpoint (Redeliver a delivery for an organization webhook)

        Redeliver a delivery for a webhook configured in an organization.

        You must be an organization owner to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need 'admin:org_hook' scope. OAuth apps cannot list, view, or edit
        webhooks that they did not create and users cannot list, view, or edit webhooks that were created by OAuth apps.

        Endpoint: POST /orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}/attempts
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER HookId
        The unique identifier of the hook. You can find this value in the 'X-GitHub-Hook-ID' header of a webhook delivery.

        Path parameter [ hook_id ]

    .PARAMETER DeliveryId
        The delivery_id value of the request

        Path parameter [ delivery_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubOrganizationRedeliverWebhookDelivery -Org 'github' -HookId 1 -DeliveryId 1

        Invokes POST /orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}/attempts

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/redeliver-webhook-delivery
        Category: orgs / webhooks

    .LINK
        https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#redeliver-a-delivery-for-an-organization-webhook
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationRedeliverWebhookDelivery.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewOrganizationRedeliverWebhookDelivery')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$HookId,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$DeliveryId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; HookId = 'hook_id'; DeliveryId = 'delivery_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/orgs/{org}/hooks/{hook_id}/deliveries/{delivery_id}/attempts'
            OperationId = 'orgs/redeliver-webhook-delivery'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Redeliver a delivery for an organization webhook')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
