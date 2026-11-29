function Set-GitHubOrganizationWebhookConfigForOrg {
<#
    .SYNOPSIS
        Update a webhook configuration for an organization

    .DESCRIPTION
        The Set-GitHubOrganizationWebhookConfigForOrg cmdlet invokes the PATCH method of the /orgs/{org}/hooks/{hook_id}/config endpoint (Update a webhook configuration for an organization)

        Updates the webhook configuration for an organization. To update more information about the webhook, including the 'active' state and 'events', use "Update an organization webhook (/rest/orgs/webhooks#update-an-organization-webhook)."

        You must be an organization owner to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need 'admin:org_hook' scope. OAuth apps cannot list, view, or edit
        webhooks that they did not create and users cannot list, view, or edit webhooks that were created by OAuth apps.

        Endpoint: PATCH /orgs/{org}/hooks/{hook_id}/config
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER HookId
        The unique identifier of the hook. You can find this value in the 'X-GitHub-Hook-ID' header of a webhook delivery.

        Path parameter [ hook_id ]

    .PARAMETER Url
        The URL to which the payloads will be delivered.

    .PARAMETER BodyContentType
        The media type used to serialize the payloads. Supported values include 'json' and 'form'. The default is 'form'.

        Body property [ content_type ]

    .PARAMETER Secret
        If provided, the 'secret' will be used as the 'key' to generate the HMAC hex digest value for delivery signature headers (https://docs.github.com/webhooks/event-payloads/#delivery-headers).

    .PARAMETER InsecureSsl
        Determines whether the SSL certificate of the host for 'url' will be verified when delivering payloads. Supported values include '0' (verification is performed) and '1' (verification is not performed). The default is '0'. We strongly recommend not setting this to '1' as you are subject to man-in-the-middle and other attacks.

        Body property [ insecure_ssl ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubOrganizationWebhookConfigForOrg -Org 'github' -HookId 1

        Invokes PATCH /orgs/{org}/hooks/{hook_id}/config

    .EXAMPLE
        Set-GitHubOrganizationWebhookConfigForOrg -Org 'github' -HookId 1 -Body @{ url = 'http://example.com/webhook' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/update-webhook-config-for-org
        Category: orgs / webhooks

    .LINK
        https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationWebhookConfigForOrg.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'Secret')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetOrganizationWebhookConfigForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$HookId,

        [string]$Url,

        [string]$BodyContentType,

        [string]$Secret,

        [object]$InsecureSsl,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; HookId = 'hook_id' }
        $BodyMap = @{ Url = 'url'; BodyContentType = 'content_type'; Secret = 'secret'; InsecureSsl = 'insecure_ssl' }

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
            Path        = '/orgs/{org}/hooks/{hook_id}/config'
            OperationId = 'orgs/update-webhook-config-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a webhook configuration for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
