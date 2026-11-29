function Get-GitHubOrganizationWebhookDeliveries {
<#
    .SYNOPSIS
        List deliveries for an organization webhook

    .DESCRIPTION
        The Get-GitHubOrganizationWebhookDeliveries cmdlet invokes the GET method of the /orgs/{org}/hooks/{hook_id}/deliveries endpoint (List deliveries for an organization webhook)

        Returns a list of webhook deliveries for a webhook configured in an organization.

        You must be an organization owner to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need 'admin:org_hook' scope. OAuth apps cannot list, view, or edit
        webhooks that they did not create and users cannot list, view, or edit webhooks that were created by OAuth apps.

        Endpoint: GET /orgs/{org}/hooks/{hook_id}/deliveries
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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
        Get-GitHubOrganizationWebhookDeliveries -Org 'github' -HookId 1

        Invokes GET /orgs/{org}/hooks/{hook_id}/deliveries

    .EXAMPLE
        Get-GitHubOrganizationWebhookDeliveries -Org 'github' -HookId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-webhook-deliveries
        Category: orgs / webhooks

    .LINK
        https://docs.github.com/rest/orgs/webhooks?apiVersion=2026-03-10#list-deliveries-for-an-organization-webhook
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationWebhookDeliveries.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationWebhookDeliveries')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$HookId,

        [long]$PerPage,

        [string]$Cursor,

        [ValidateSet('success', 'failure')]
        [string]$Status,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; HookId = 'hook_id' }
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
            Path        = '/orgs/{org}/hooks/{hook_id}/deliveries'
            OperationId = 'orgs/list-webhook-deliveries'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
