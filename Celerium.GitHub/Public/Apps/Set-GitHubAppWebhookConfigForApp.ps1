function Set-GitHubAppWebhookConfigForApp {
<#
    .SYNOPSIS
        Update a webhook configuration for an app

    .DESCRIPTION
        The Set-GitHubAppWebhookConfigForApp cmdlet invokes the PATCH method of the /app/hook/config endpoint (Update a webhook configuration for an app)

        Updates the webhook configuration for a GitHub App. For more information about configuring a webhook for your app, see "Creating a GitHub App (/developers/apps/creating-a-github-app)."

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: PATCH /app/hook/config
        API version: 2026-03-10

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
        Set-GitHubAppWebhookConfigForApp

        Invokes PATCH /app/hook/config

    .EXAMPLE
        Set-GitHubAppWebhookConfigForApp -Body @{ url = 'https://example.com/webhook' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/update-webhook-config-for-app
        Category: apps / webhooks
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-an-app
        https://celerium.github.io/Celerium.GitHub/site/Apps/Set-GitHubAppWebhookConfigForApp.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'Secret')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetAppWebhookConfigForApp')]
    param (
        [string]$Url,

        [string]$BodyContentType,

        [string]$Secret,

        [object]$InsecureSsl,

        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Url = 'url'; BodyContentType = 'content_type'; Secret = 'secret'; InsecureSsl = 'insecure_ssl' }

        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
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
            Path        = '/app/hook/config'
            OperationId = 'apps/update-webhook-config-for-app'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a webhook configuration for an app')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
