function Get-GitHubRepositoryWebhookConfigForRepo {
<#
    .SYNOPSIS
        Get a webhook configuration for a repository

    .DESCRIPTION
        The Get-GitHubRepositoryWebhookConfigForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/hooks/{hook_id}/config endpoint (Get a webhook configuration for a repository)

        Returns the webhook configuration for a repository. To get more information about the webhook, including the 'active' state and 'events', use "Get a repository webhook (/rest/webhooks/repos#get-a-repository-webhook)."

        OAuth app tokens and personal access tokens (classic) need the 'read:repo_hook' or 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/hooks/{hook_id}/config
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryWebhookConfigForRepo -Owner 'octocat' -Repo 'Hello-World' -HookId 1

        Invokes GET /repos/{owner}/{repo}/hooks/{hook_id}/config

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-webhook-config-for-repo
        Category: repos / webhooks

    .LINK
        https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-webhook-configuration-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryWebhookConfigForRepo.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryWebhookConfigForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$HookId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; HookId = 'hook_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/hooks/{hook_id}/config'
            OperationId = 'repos/get-webhook-config-for-repo'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
