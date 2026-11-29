function Get-GitHubActivityThread {
<#
    .SYNOPSIS
        Get a thread

    .DESCRIPTION
        The Get-GitHubActivityThread cmdlet invokes the GET method of the /notifications/threads/{thread_id} endpoint (Get a thread)

        Gets information about a notification thread.

        Endpoint: GET /notifications/threads/{thread_id}
        API version: 2026-03-10

    .PARAMETER ThreadId
        The unique identifier of the notification thread. This corresponds to the value returned in the 'id' field when you retrieve notifications (for example with the 'GET /notifications' operation (https://docs.github.com/rest/activity/notifications#list-notifications-for-the-authenticated-user)).

        Path parameter [ thread_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActivityThread -ThreadId 1

        Invokes GET /notifications/threads/{thread_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/get-thread
        Category: activity / notifications
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#get-a-thread
        https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityThread.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActivityThread')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$ThreadId,

        [string]$Accept
    )

    process {

        $PathMap = @{ ThreadId = 'thread_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/notifications/threads/{thread_id}'
            OperationId = 'activity/get-thread'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
