function Get-GitHubRepositoryWebhookDeliveries {
<#
    .SYNOPSIS
        List deliveries for a repository webhook

    .DESCRIPTION
        The Get-GitHubRepositoryWebhookDeliveries cmdlet invokes the GET method of the /repos/{owner}/{repo}/hooks/{hook_id}/deliveries endpoint (List deliveries for a repository webhook)

        Returns a list of webhook deliveries for a webhook configured in a repository.

        Endpoint: GET /repos/{owner}/{repo}/hooks/{hook_id}/deliveries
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

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Cursor
        Used for pagination: the starting delivery from which the page of deliveries is fetched. Refer to the 'link' header for the next and previous page cursors.

        Query parameter [ cursor ]

    .PARAMETER Status
        Returns webhook deliveries filtered by delivery outcome classification based on 'status_code' range. A 'status' of 'success' returns deliveries with a 'status_code' in the 200-399 range (inclusive). A 'status' of 'failure' returns deliveries with a 'status_code' in the 400-599 range (inclusive).

        Query parameter [ status ]

        Allowed values:
        'success', 'failure'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryWebhookDeliveries -Owner 'octocat' -Repo 'Hello-World' -HookId 1

        Invokes GET /repos/{owner}/{repo}/hooks/{hook_id}/deliveries

    .EXAMPLE
        Get-GitHubRepositoryWebhookDeliveries -Owner 'octocat' -Repo 'Hello-World' -HookId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-webhook-deliveries
        Category: repos / webhooks

    .LINK
        https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#list-deliveries-for-a-repository-webhook
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryWebhookDeliveries.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryWebhookDeliveries')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$HookId,

        [long]$PerPage,

        [string]$Cursor,

        [ValidateSet('success', 'failure')]
        [string]$Status,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; HookId = 'hook_id' }
        $QueryMap = @{ PerPage = 'per_page'; Cursor = 'cursor'; Status = 'status' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/hooks/{hook_id}/deliveries'
            OperationId = 'repos/list-webhook-deliveries'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
