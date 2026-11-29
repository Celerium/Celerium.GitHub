function Get-GitHubActionsConcurrencyGroupForRepository {
<#
    .SYNOPSIS
        Get a concurrency group for a repository

    .DESCRIPTION
        The Get-GitHubActionsConcurrencyGroupForRepository cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/concurrency_groups/{concurrency_group_name} endpoint (Get a concurrency group for a repository)

        Gets a specific concurrency group for a repository, including all instances in the group's queue.
        Returns 404 if the group is inactive or does not exist.

        Optionally, pass 'ahead_of_run' or 'ahead_of_job' to filter the results to only the items
        ahead of the specified workflow run or job in the queue, plus the specified item itself
        (returned as the last element). This is useful for determining what is blocking a particular
        run or job. Returns 422 if the specified run or job is not in this concurrency group.

        When using 'ahead_of_run', this matches workflow-level concurrency and any reusable-workflow
        leases held on behalf of that run. Job-level leases within the run are not considered to
        block the run as a whole. Use 'ahead_of_job' to match job-level concurrency and reusable-workflow
        leases on the job's ancestor paths.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

        Endpoint: GET /repos/{owner}/{repo}/actions/concurrency_groups/{concurrency_group_name}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER ConcurrencyGroupName
        The name of the concurrency group.

        Path parameter [ concurrency_group_name ]

    .PARAMETER AheadOfRun
        Filter to items ahead of this workflow run ID in the queue, plus the run itself.
        Matches workflow-level concurrency and reusable-workflow leases held on behalf of
        the run. Mutually exclusive with 'ahead_of_job'.

        Query parameter [ ahead_of_run ]

    .PARAMETER AheadOfJob
        Filter to items ahead of this job ID in the queue, plus the job itself.
        Matches job-level concurrency and reusable-workflow leases on the job's
        ancestor paths. Mutually exclusive with 'ahead_of_run'.

        Query parameter [ ahead_of_job ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsConcurrencyGroupForRepository -Owner 'octocat' -Repo 'Hello-World' -ConcurrencyGroupName '<concurrency_group_name>'

        Invokes GET /repos/{owner}/{repo}/actions/concurrency_groups/{concurrency_group_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-concurrency-group-for-repository
        Category: actions / concurrency-groups

    .LINK
        https://docs.github.com/rest/actions/concurrency-groups?apiVersion=2026-03-10#get-a-concurrency-group-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsConcurrencyGroupForRepository.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsConcurrencyGroupForRepository')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$ConcurrencyGroupName,

        [long]$AheadOfRun,

        [long]$AheadOfJob,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; ConcurrencyGroupName = 'concurrency_group_name' }
        $QueryMap = @{ AheadOfRun = 'ahead_of_run'; AheadOfJob = 'ahead_of_job' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/concurrency_groups/{concurrency_group_name}'
            OperationId = 'actions/get-concurrency-group-for-repository'
            PathParameters = $PathValues
            PaginationProperty = 'group_members'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
