function New-GitHubCheckRerequestSuite {
<#
    .SYNOPSIS
        Rerequest a check suite

    .DESCRIPTION
        The New-GitHubCheckRerequestSuite cmdlet invokes the POST method of the /repos/{owner}/{repo}/check-suites/{check_suite_id}/rerequest endpoint (Rerequest a check suite)

        Triggers GitHub to rerequest an existing check suite, without pushing new code to a repository. This endpoint will trigger the 'check_suite' webhook (https://docs.github.com/webhooks/event-payloads/#check_suite) event with the action 'rerequested'. When a check suite is 'rerequested', its 'status' is reset to 'queued' and the 'conclusion' is cleared.

        Endpoint: POST /repos/{owner}/{repo}/check-suites/{check_suite_id}/rerequest
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER CheckSuiteId
        The unique identifier of the check suite.

        Path parameter [ check_suite_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCheckRerequestSuite -Owner 'octocat' -Repo 'Hello-World' -CheckSuiteId 1

        Invokes POST /repos/{owner}/{repo}/check-suites/{check_suite_id}/rerequest

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: checks/rerequest-suite
        Category: checks / suites

    .LINK
        https://docs.github.com/rest/checks/suites?apiVersion=2026-03-10#rerequest-a-check-suite
        https://celerium.github.io/Celerium.GitHub/site/Checks/New-GitHubCheckRerequestSuite.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCheckRerequestSuite')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$CheckSuiteId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CheckSuiteId = 'check_suite_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/check-suites/{check_suite_id}/rerequest'
            OperationId = 'checks/rerequest-suite'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Rerequest a check suite')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
