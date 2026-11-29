function Set-GitHubRepositoryWebhook {
<#
    .SYNOPSIS
        Update a repository webhook

    .DESCRIPTION
        The Set-GitHubRepositoryWebhook cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/hooks/{hook_id} endpoint (Update a repository webhook)

        Updates a webhook configured in a repository. If you previously had a 'secret' set, you must provide the same 'secret' or set a new 'secret' or the secret will be removed. If you are only updating individual webhook 'config' properties, use "Update a webhook configuration for a repository (/rest/webhooks/repo-config#update-a-webhook-configuration-for-a-repository)."

        Endpoint: PATCH /repos/{owner}/{repo}/hooks/{hook_id}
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

    .PARAMETER Config
        Configuration object of the webhook

    .PARAMETER Events
        Determines what events (https://docs.github.com/webhooks/event-payloads) the hook is triggered for. This replaces the entire array of events.

    .PARAMETER AddEvents
        Determines a list of events to be added to the list of events that the Hook triggers for.

        Body property [ add_events ]

    .PARAMETER RemoveEvents
        Determines a list of events to be removed from the list of events that the Hook triggers for.

        Body property [ remove_events ]

    .PARAMETER Active
        Determines if notifications are sent when the webhook is triggered. Set to 'true' to send notifications.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryWebhook -Owner 'octocat' -Repo 'Hello-World' -HookId 1

        Invokes PATCH /repos/{owner}/{repo}/hooks/{hook_id}

    .EXAMPLE
        Set-GitHubRepositoryWebhook -Owner 'octocat' -Repo 'Hello-World' -HookId 1 -Body @{ config = @{ key = 'value' } }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/update-webhook
        Category: repos / webhooks

    .LINK
        https://docs.github.com/rest/repos/webhooks?apiVersion=2026-03-10#update-a-repository-webhook
        https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryWebhook.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryWebhook')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$HookId,

        [object]$Config,

        [string[]]$Events,

        [string[]]$AddEvents,

        [string[]]$RemoveEvents,

        [switch]$Active,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; HookId = 'hook_id' }
        $BodyMap = @{ Config = 'config'; Events = 'events'; AddEvents = 'add_events'; RemoveEvents = 'remove_events'; Active = 'active' }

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
            Path        = '/repos/{owner}/{repo}/hooks/{hook_id}'
            OperationId = 'repos/update-webhook'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a repository webhook')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
