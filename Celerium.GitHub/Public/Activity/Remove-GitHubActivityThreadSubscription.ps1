function Remove-GitHubActivityThreadSubscription {
<#
    .SYNOPSIS
        Delete a thread subscription

    .DESCRIPTION
        The Remove-GitHubActivityThreadSubscription cmdlet invokes the DELETE method of the /notifications/threads/{thread_id}/subscription endpoint (Delete a thread subscription)

        Mutes all future notifications for a conversation until you comment on the thread or get an @mention. If you are watching the repository of the thread, you will still receive notifications. To ignore future notifications for a repository you are watching, use the Set a thread subscription (https://docs.github.com/rest/activity/notifications#set-a-thread-subscription) endpoint and set 'ignore' to 'true'.

        Endpoint: DELETE /notifications/threads/{thread_id}/subscription
        API version: 2026-03-10

    .PARAMETER ThreadId
        The unique identifier of the notification thread. This corresponds to the value returned in the 'id' field when you retrieve notifications (for example with the 'GET /notifications' operation (https://docs.github.com/rest/activity/notifications#list-notifications-for-the-authenticated-user)).

        Path parameter [ thread_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubActivityThreadSubscription -ThreadId 1

        Invokes DELETE /notifications/threads/{thread_id}/subscription

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/delete-thread-subscription
        Category: activity / notifications
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#delete-a-thread-subscription
        https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityThreadSubscription.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActivityThreadSubscription')]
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
            Method      = 'DELETE'
            Path        = '/notifications/threads/{thread_id}/subscription'
            OperationId = 'activity/delete-thread-subscription'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a thread subscription')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
