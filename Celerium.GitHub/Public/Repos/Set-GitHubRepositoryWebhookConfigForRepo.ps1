function Set-GitHubRepositoryWebhookConfigForRepo {
<#
    .SYNOPSIS
        Update a webhook configuration for a repository

    .DESCRIPTION
        The Set-GitHubRepositoryWebhookConfigForRepo cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/hooks/{hook_id}/config endpoint (Update a webhook configuration for a repository)

        Updates the webhook configuration for a repository. To update more information about the webhook, including the 'active' state and 'events', use "Update a repository webhook (/rest/webhooks/repos#update-a-repository-webhook)."

        OAuth app tokens and personal access tokens (classic) need the 'write:repo_hook' or 'repo' scope to use this endpoint.

        Endpoint: PATCH /repos/{owner}/{repo}/hooks/{hook_id}/config
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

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
        Set-GitHubRepositoryWebhookConfigForRepo -Owner 'octocat' -Repo 'Hello-World' -HookId 1

        Invokes PATCH /repos/{owner}/{repo}/hooks/{hook_id}/config

    .EXAMPLE
        Set-GitHubRepositoryWebhookConfigForRepo -Owner 'octocat' -Repo 'Hello-World' -HookId 1 -Body @{ url = 'https://example.com/webhook' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/update-webhook-config-for-repo
        Category: repos / webhooks

    .LINK
        https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-webhook-configuration-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryWebhookConfigForRepo.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'Secret')]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryWebhookConfigForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$HookId,

        [string]$Url,

        [string]$BodyContentType,

        [string]$Secret,

        [object]$InsecureSsl,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; HookId = 'hook_id' }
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
            Path        = '/repos/{owner}/{repo}/hooks/{hook_id}/config'
            OperationId = 'repos/update-webhook-config-for-repo'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a webhook configuration for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
