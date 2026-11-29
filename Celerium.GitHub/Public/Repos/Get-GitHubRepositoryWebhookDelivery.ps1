function Get-GitHubRepositoryWebhookDelivery {
<#
    .SYNOPSIS
        Get a delivery for a repository webhook

    .DESCRIPTION
        The Get-GitHubRepositoryWebhookDelivery cmdlet invokes the GET method of the /repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id} endpoint (Get a delivery for a repository webhook)

        Returns a delivery for a webhook configured in a repository.

        Endpoint: GET /repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}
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

    .PARAMETER DeliveryId
        The delivery_id value of the request

        Path parameter [ delivery_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryWebhookDelivery -Owner 'octocat' -Repo 'Hello-World' -HookId 1 -DeliveryId 1

        Invokes GET /repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-webhook-delivery
        Category: repos / webhooks

    .LINK
        https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#get-a-delivery-for-a-repository-webhook
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryWebhookDelivery.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryWebhookDelivery')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$HookId,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$DeliveryId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; HookId = 'hook_id'; DeliveryId = 'delivery_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}'
            OperationId = 'repos/get-webhook-delivery'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
