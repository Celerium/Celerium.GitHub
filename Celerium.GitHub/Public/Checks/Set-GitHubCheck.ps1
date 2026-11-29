function Set-GitHubCheck {
<#
    .SYNOPSIS
        Update a check run

    .DESCRIPTION
        The Set-GitHubCheck cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/check-runs/{check_run_id} endpoint (Update a check run)

        Updates a check run for a specific commit in a repository.
        [!NOTE]
        The endpoints to manage checks only look for pushes in the repository where the check suite or check run were created. Pushes to a branch in a forked repository are not detected and return an empty 'pull_requests' array.

        OAuth apps and personal access tokens (classic) cannot use this endpoint.

        Endpoint: PATCH /repos/{owner}/{repo}/check-runs/{check_run_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER CheckRunId
        The unique identifier of the check run.

        Path parameter [ check_run_id ]

    .PARAMETER Name
        The name of the check. For example, "code-coverage".

    .PARAMETER DetailsUrl
        The URL of the integrator's site that has the full details of the check.

        Body property [ details_url ]

    .PARAMETER ExternalId
        A reference for the run on the integrator's system.

        Body property [ external_id ]

    .PARAMETER StartedAt
        This is a timestamp in ISO 8601 (https://en.wikipedia.org/wiki/ISO_8601) format: 'YYYY-MM-DDTHH:MM:SSZ'.

        Body property [ started_at ]

    .PARAMETER Status
        The current status of the check run. Only GitHub Actions can set a status of 'waiting', 'pending', or 'requested'.

        Allowed values:
        'queued', 'in_progress', 'completed', 'waiting', 'requested', 'pending'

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
        Possible further actions the integrator can perform, which a user may trigger. Each action includes a 'label', 'identifier' and 'description'. A maximum of three actions are accepted. To learn more about check runs and requested actions, see "Check runs and requested actions (https://docs.github.com/rest/guides/using-the-rest-api-to-interact-with-checks#check-runs-and-requested-actions)."

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCheck -Owner 'octocat' -Repo 'Hello-World' -CheckRunId 1

        Invokes PATCH /repos/{owner}/{repo}/check-runs/{check_run_id}

    .EXAMPLE
        Set-GitHubCheck -Owner 'octocat' -Repo 'Hello-World' -CheckRunId 1 -Body @{ name = 'mighty_readme' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: checks/update
        Category: checks / runs

    .LINK
        https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#update-a-check-run
        https://celerium.github.io/Celerium.GitHub/site/Checks/Set-GitHubCheck.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCheck')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$CheckRunId,

        [string]$Name,

        [string]$DetailsUrl,

        [string]$ExternalId,

        [string]$StartedAt,

        [ValidateSet('queued', 'in_progress', 'completed', 'waiting', 'requested', 'pending')]
        [string]$Status,

        [ValidateSet('action_required', 'cancelled', 'failure', 'neutral', 'success', 'skipped', 'stale', 'timed_out')]
        [string]$Conclusion,

        [string]$CompletedAt,

        [object]$Output,

        [object[]]$Actions,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CheckRunId = 'check_run_id' }
        $BodyMap = @{ Name = 'name'; DetailsUrl = 'details_url'; ExternalId = 'external_id'; StartedAt = 'started_at'; Status = 'status'; Conclusion = 'conclusion'; CompletedAt = 'completed_at'; Output = 'output'; Actions = 'actions' }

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
            Path        = '/repos/{owner}/{repo}/check-runs/{check_run_id}'
            OperationId = 'checks/update'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a check run')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
