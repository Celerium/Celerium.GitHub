function Get-GitHubAppWebhookConfigForApp {
<#
    .SYNOPSIS
        Get a webhook configuration for an app

    .DESCRIPTION
        The Get-GitHubAppWebhookConfigForApp cmdlet invokes the GET method of the /app/hook/config endpoint (Get a webhook configuration for an app)

        Returns the webhook configuration for a GitHub App. For more information about configuring a webhook for your app, see "Creating a GitHub App (/developers/apps/creating-a-github-app)."

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: GET /app/hook/config
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAppWebhookConfigForApp

        Invokes GET /app/hook/config

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/get-webhook-config-for-app
        Category: apps / webhooks
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-an-app
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppWebhookConfigForApp.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppWebhookConfigForApp')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/app/hook/config'
            OperationId = 'apps/get-webhook-config-for-app'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
