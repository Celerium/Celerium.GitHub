function Get-GitHubCheckForSuite {
<#
    .SYNOPSIS
        List check runs in a check suite

    .DESCRIPTION
        The Get-GitHubCheckForSuite cmdlet invokes the GET method of the /repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs endpoint (List check runs in a check suite)

        Lists check runs for a check suite using its 'id'.
        [!NOTE]
        The endpoints to manage checks only look for pushes in the repository where the check suite or check run were created. Pushes to a branch in a forked repository are not detected and return an empty 'pull_requests' array.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint on a private repository.

        Endpoint: GET /repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs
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

    .PARAMETER CheckName
        Returns check runs with the specified 'name'.

        Query parameter [ check_name ]

    .PARAMETER Status
        Returns check runs with the specified 'status'.

        Query parameter [ status ]

        Allowed values:
        'queued', 'in_progress', 'completed'

    .PARAMETER Filter
        Filters check runs by their 'completed_at' timestamp. 'latest' returns the most recent check runs.

        Query parameter [ filter ]

        Default value: latest

        Allowed values:
        'latest', 'all'

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCheckForSuite -Owner 'octocat' -Repo 'Hello-World' -CheckSuiteId 1

        Invokes GET /repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs

    .EXAMPLE
        Get-GitHubCheckForSuite -Owner 'octocat' -Repo 'Hello-World' -CheckSuiteId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: checks/list-for-suite
        Category: checks / runs

    .LINK
        https://docs.github.com/rest/checks/runs?apiVersion=2026-03-10#list-check-runs-in-a-check-suite
        https://celerium.github.io/Celerium.GitHub/site/Checks/Get-GitHubCheckForSuite.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCheckForSuite')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$CheckSuiteId,

        [string]$CheckName,

        [ValidateSet('queued', 'in_progress', 'completed')]
        [string]$Status,

        [ValidateSet('latest', 'all')]
        [string]$Filter,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CheckSuiteId = 'check_suite_id' }
        $QueryMap = @{ CheckName = 'check_name'; Status = 'status'; Filter = 'filter'; PerPage = 'per_page'; Page = 'page' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs'
            OperationId = 'checks/list-for-suite'
            PathParameters = $PathValues
            PaginationProperty = 'check_runs'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
