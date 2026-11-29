function Set-GitHubIssue {
<#
    .SYNOPSIS
        Update an issue

    .DESCRIPTION
        The Set-GitHubIssue cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/issues/{issue_number} endpoint (Update an issue)

        Issue owners and users with push access or Triage role can edit an issue.

        This endpoint supports the following custom media types. For more information, see "Media types (https://docs.github.com/rest/using-the-rest-api/getting-started-with-the-rest-api#media-types)."

        - 'application/vnd.github.raw+json': Returns the raw markdown body. Response will include 'body'. This is the default if you do not pass any specific media type.
        - 'application/vnd.github.text+json': Returns a text only representation of the markdown body. Response will include 'body_text'.
        - 'application/vnd.github.html+json': Returns HTML rendered from the body's markdown. Response will include 'body_html'.
        - 'application/vnd.github.full+json': Returns raw, text, and HTML representations. Response will include 'body', 'body_text', and 'body_html'.

        Endpoint: PATCH /repos/{owner}/{repo}/issues/{issue_number}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER IssueNumber
        The number that identifies the issue.

        Path parameter [ issue_number ]

    .PARAMETER Title
        The title of the issue.

    .PARAMETER BodyText
        The contents of the issue.

        Body property [ body ]

    .PARAMETER State
        The open or closed state of the issue.

        Allowed values:
        'open', 'closed'

    .PARAMETER Status
        The status to give the issue. Can be 'Backlog', 'Todo', 'In progress', 'In review', 'Done', 'Not planned', or 'Duplicate'. If omitted, the current status is preserved unless 'state' or 'state_reason' changes. Setting a status also updates 'state' and 'state_reason' as needed. If provided, 'state' and 'state_reason' must be consistent with the requested status. Changing the status to 'Duplicate' requires 'duplicate_issue_id'. Cannot be 'null' or an empty string. The status and other applied field changes are saved together. If the status cannot be saved, those field changes are rolled back. Ignored when issue statuses aren't available in the repository. Issue statuses are in preview and only available to accounts enrolled in the preview.

    .PARAMETER StateReason
        The reason for the state change. Ignored unless 'state' is changed.

        Body property [ state_reason ]

        Allowed values:
        'completed', 'not_planned', 'duplicate', 'reopened'

    .PARAMETER DuplicateIssueId
        The ID of the issue that this issue duplicates, used when marking this issue as a duplicate with 'status: Duplicate' or 'state_reason: duplicate'. The issue must exist and be accessible to the authenticated user.

        Body property [ duplicate_issue_id ]

    .PARAMETER Milestone
        The 'number' of the milestone to associate this issue with or use 'null' to remove the current milestone. Only users with push access can set the milestone for issues. Without push access to the repository, milestone changes are silently dropped.

    .PARAMETER Labels
        Labels to associate with this issue. Pass one or more labels to _replace_ the set of labels on this issue. Send an empty array ('[]') to clear all labels from the issue. Only users with push access can set labels for issues. Without push access to the repository, label changes are silently dropped.

    .PARAMETER Assignees
        Usernames to assign to this issue. Pass one or more user logins to _replace_ the set of assignees on this issue. Send an empty array ('[]') to clear all assignees from the issue. Only users with push access can set assignees for new issues. Without push access to the repository, assignee changes are silently dropped.

    .PARAMETER IssueFieldValues
        An array of issue field values to set on this issue. Each field value must include the field ID and the value to set. Only users with push access can set field values for issues

        Body property [ issue_field_values ]

    .PARAMETER Type
        The issue type to associate with this issue. Only users with push access can set the type for issues. Without push access to the repository, type changes are silently dropped.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1

        Invokes PATCH /repos/{owner}/{repo}/issues/{issue_number}

    .EXAMPLE
        Set-GitHubIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Body @{ title = @{ key = 'value' } }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/update
        Category: issues / issues

    .LINK
        https://docs.github.com/rest/issues/issues?apiVersion=2026-03-10#update-an-issue
        https://celerium.github.io/Celerium.GitHub/site/Issues/Set-GitHubIssue.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetIssue')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [object]$Title,

        [string]$BodyText,

        [ValidateSet('open', 'closed')]
        [string]$State,

        [string]$Status,

        [ValidateSet('completed', 'not_planned', 'duplicate', 'reopened')]
        [string]$StateReason,

        [long]$DuplicateIssueId,

        [object]$Milestone,

        [object[]]$Labels,

        [object[]]$Assignees,

        [object[]]$IssueFieldValues,

        [object]$Type,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number' }
        $BodyMap = @{ Title = 'title'; BodyText = 'body'; State = 'state'; Status = 'status'; StateReason = 'state_reason'; DuplicateIssueId = 'duplicate_issue_id'; Milestone = 'milestone'; Labels = 'labels'; Assignees = 'assignees'; IssueFieldValues = 'issue_field_values'; Type = 'type' }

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
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}'
            OperationId = 'issues/update'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update an issue')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
