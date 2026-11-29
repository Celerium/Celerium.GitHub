function Get-GitHubIssueCheckUserCanBeAssignedToIssue {
<#
    .SYNOPSIS
        Check if a user can be assigned to a issue

    .DESCRIPTION
        The Get-GitHubIssueCheckUserCanBeAssignedToIssue cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee} endpoint (Check if a user can be assigned to a issue)

        Checks if a user has permission to be assigned to a specific issue.

        If the 'assignee' can be assigned to this issue, a '204' status code with no content is returned.

        Otherwise a '404' status code is returned.

        Endpoint: GET /repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}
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

    .PARAMETER Assignee
        The assignee value of the request

        Path parameter [ assignee ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubIssueCheckUserCanBeAssignedToIssue -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -Assignee '<assignee>'

        Invokes GET /repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/check-user-can-be-assigned-to-issue
        Category: issues / assignees
        Boolean endpoint: returns $true for a 204 response & $false for a 404 response

    .LINK
        https://docs.github.com/rest/issues/assignees?apiVersion=2026-03-10#check-if-a-user-can-be-assigned-to-a-issue
        https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueCheckUserCanBeAssignedToIssue.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHIssueCheckUserCanBeAssignedToIssue')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Assignee,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number'; Assignee = 'assignee' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}'
            OperationId = 'issues/check-user-can-be-assigned-to-issue'
            PathParameters = $PathValues
            StatusCodeAsBoolean = $true
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
