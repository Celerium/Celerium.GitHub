function New-GitHubCheck {
<#
    .SYNOPSIS
        Create a check run

    .DESCRIPTION
        The New-GitHubCheck cmdlet invokes the POST method of the /repos/{owner}/{repo}/check-runs endpoint (Create a check run)

        Creates a new check run for a specific commit in a repository.

        To create a check run, you must use a GitHub App. OAuth apps and authenticated users are not able to create a check suite.

        In a check suite, GitHub limits the number of check runs with the same name to 1000. Once these check runs exceed 1000, GitHub will start to automatically delete older check runs.
        [!NOTE]
        The Checks API only looks for pushes in the repository where the check suite or check run were created. Pushes to a branch in a forked repository are not detected and return an empty 'pull_requests' array.

        Endpoint: POST /repos/{owner}/{repo}/check-runs
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Name
        The name of the check. For example, "code-coverage".

        Required unless -Body is used

    .PARAMETER HeadSha
        The SHA of the commit.

        Required unless -Body is used

        Body property [ head_sha ]

    .PARAMETER DetailsUrl
        The URL of the integrator's site that has the full details of the check. If the integrator does not provide this, then the homepage of the GitHub app is used.

        Body property [ details_url ]

    .PARAMETER ExternalId
        A reference for the run on the integrator's system.

        Body property [ external_id ]

    .PARAMETER Status
        The current status of the check run. Only GitHub Actions can set a status of 'waiting', 'pending', or 'requested'.

        Default value: queued

        Allowed values:
        'queued', 'in_progress', 'completed', 'waiting', 'requested', 'pending'

    .PARAMETER StartedAt
        The time that the check run began. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Body property [ started_at ]

    .PARAMETER Conclusion
        Required if you provide 'completed_at' or a 'status' of 'completed'. The final conclusion of the check.
        Note: Providing 'conclusion' will automatically set the 'status' parameter to 'completed'. You cannot change a check run conclusion to 'stale', only GitHub can set this.

        Allowed values:
        'action_required', 'cancelled', 'failure', 'neutral', 'success', 'skipped', 'stale', 'timed_out'

    .PARAMETER CompletedAt
        The time the check completed. This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Body property [ completed_at ]

    .PARAMETER Output
        Check runs can accept a variety of data in the 'output' object, including a 'title' and 'summary' and can optionally provide descriptive details about the run.

    .PARAMETER Actions
        Displays a button on GitHub that can be clicked to alert your app to do additional tasks. For example, a code linting app can display a button that automatically fixes detected errors. The button created in this object is displayed after the check run completes. When a user clicks the button, GitHub sends the 'check_run.requested_action' webhook (https://docs.github.com/webhooks/event-payloads/#check_run) to your app. Each action includes a 'label', 'identifier' and 'description'. A maximum of three actions are accepted. To learn more about check runs and requested actions, see "Check runs and requested actions (https://docs.github.com/rest/guides/using-the-rest-api-to-interact-with-checks#check-runs-and-requested-actions)."

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCheck -Owner 'octocat' -Repo 'Hello-World' -Name 'mighty_readme' -HeadSha 'ce587453ced02b1526dfb4cb910479d431683101' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/check-runs

    .EXAMPLE
        New-GitHubCheck -Owner 'octocat' -Repo 'Hello-World' -Body @{ name = 'mighty_readme' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: checks/create
        Category: checks / runs

    .LINK
        https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#create-a-check-run
        https://celerium.github.io/Celerium.GitHub/site/Checks/New-GitHubCheck.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCheck')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$HeadSha,

        [string]$DetailsUrl,

        [string]$ExternalId,

        [ValidateSet('queued', 'in_progress', 'completed', 'waiting', 'requested', 'pending')]
        [string]$Status,

        [string]$StartedAt,

        [ValidateSet('action_required', 'cancelled', 'failure', 'neutral', 'success', 'skipped', 'stale', 'timed_out')]
        [string]$Conclusion,

        [string]$CompletedAt,

        [object]$Output,

        [object[]]$Actions,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Name = 'name'; HeadSha = 'head_sha'; DetailsUrl = 'details_url'; ExternalId = 'external_id'; Status = 'status'; StartedAt = 'started_at'; Conclusion = 'conclusion'; CompletedAt = 'completed_at'; Output = 'output'; Actions = 'actions' }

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
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/check-runs'
            OperationId = 'checks/create'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a check run')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
