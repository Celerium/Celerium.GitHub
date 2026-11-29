function Remove-GitHubActivityMarkThreadAsDone {
<#
    .SYNOPSIS
        Mark a thread as done

    .DESCRIPTION
        The Remove-GitHubActivityMarkThreadAsDone cmdlet invokes the DELETE method of the /notifications/threads/{thread_id} endpoint (Mark a thread as done)

        Marks a thread as "done." Marking a thread as "done" is equivalent to marking a notification in your notification inbox on GitHub as done: https://github.com/notifications.

        Endpoint: DELETE /notifications/threads/{thread_id}
        API version: 2026-03-10

    .PARAMETER ThreadId
        The unique identifier of the notification thread. This corresponds to the value returned in the 'id' field when you retrieve notifications (for example with the 'GET /notifications' operation (https://docs.github.com/rest/activity/notifications#list-notifications-for-the-authenticated-user)).

        Path parameter [ thread_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubActivityMarkThreadAsDone -ThreadId 1

        Invokes DELETE /notifications/threads/{thread_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/mark-thread-as-done
        Category: activity / notifications
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/activity/notifications?apiVersion=2026-03-10#mark-a-thread-as-done
        https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityMarkThreadAsDone.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActivityMarkThreadAsDone')]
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
            Path        = '/notifications/threads/{thread_id}'
            OperationId = 'activity/mark-thread-as-done'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Mark a thread as done')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
