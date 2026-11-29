function Get-GitHubIssueEvent {
<#
    .SYNOPSIS
        Get an issue event

    .DESCRIPTION
        The Get-GitHubIssueEvent cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/events/{event_id} endpoint (Get an issue event)

        Gets a single event by the event id.

        Endpoint: GET /repos/{owner}/{repo}/issues/events/{event_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER EventId
        The event_id value of the request

        Path parameter [ event_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubIssueEvent -Owner 'octocat' -Repo 'Hello-World' -EventId 1

        Invokes GET /repos/{owner}/{repo}/issues/events/{event_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/get-event
        Category: issues / events

    .LINK
        https://docs.github.com/rest/issues/events?apiVersion=2026-03-10#get-an-issue-event
        https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueEvent.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHIssueEvent')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$EventId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; EventId = 'event_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/issues/events/{event_id}'
            OperationId = 'issues/get-event'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
