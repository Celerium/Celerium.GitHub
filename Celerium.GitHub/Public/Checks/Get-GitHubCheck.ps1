function Get-GitHubCheck {
<#
    .SYNOPSIS
        Get a check run

    .DESCRIPTION
        The Get-GitHubCheck cmdlet invokes the GET method of the /repos/{owner}/{repo}/check-runs/{check_run_id} endpoint (Get a check run)

        Gets a single check run using its 'id'.
        [!NOTE]
        The Checks API only looks for pushes in the repository where the check suite or check run were created. Pushes to a branch in a forked repository are not detected and return an empty 'pull_requests' array.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint on a private repository.

        Endpoint: GET /repos/{owner}/{repo}/check-runs/{check_run_id}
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCheck -Owner 'octocat' -Repo 'Hello-World' -CheckRunId 1

        Invokes GET /repos/{owner}/{repo}/check-runs/{check_run_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: checks/get
        Category: checks / runs

    .LINK
        https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#get-a-check-run
        https://celerium.github.io/Celerium.GitHub/site/Checks/Get-GitHubCheck.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCheck')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$CheckRunId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CheckRunId = 'check_run_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/check-runs/{check_run_id}'
            OperationId = 'checks/get'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
