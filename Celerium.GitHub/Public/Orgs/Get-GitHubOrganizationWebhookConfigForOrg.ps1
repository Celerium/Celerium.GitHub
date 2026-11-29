function Get-GitHubOrganizationWebhookConfigForOrg {
<#
    .SYNOPSIS
        Get a webhook configuration for an organization

    .DESCRIPTION
        The Get-GitHubOrganizationWebhookConfigForOrg cmdlet invokes the GET method of the /orgs/{org}/hooks/{hook_id}/config endpoint (Get a webhook configuration for an organization)

        Returns the webhook configuration for an organization. To get more information about the webhook, including the 'active' state and 'events', use "Get an organization webhook (/rest/orgs/webhooks#get-an-organization-webhook)."

        You must be an organization owner to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need 'admin:org_hook' scope. OAuth apps cannot list, view, or edit
        webhooks that they did not create and users cannot list, view, or edit webhooks that were created by OAuth apps.

        Endpoint: GET /orgs/{org}/hooks/{hook_id}/config
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER HookId
        The unique identifier of the hook. You can find this value in the 'X-GitHub-Hook-ID' header of a webhook delivery.

        Path parameter [ hook_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationWebhookConfigForOrg -Org 'github' -HookId 1

        Invokes GET /orgs/{org}/hooks/{hook_id}/config

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/get-webhook-config-for-org
        Category: orgs / webhooks

    .LINK
        https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationWebhookConfigForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationWebhookConfigForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$HookId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; HookId = 'hook_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/hooks/{hook_id}/config'
            OperationId = 'orgs/get-webhook-config-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
