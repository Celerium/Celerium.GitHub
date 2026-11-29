function Get-GitHubRepositoryActivities {
<#
    .SYNOPSIS
        List repository activities

    .DESCRIPTION
        The Get-GitHubRepositoryActivities cmdlet invokes the GET method of the /repos/{owner}/{repo}/activity endpoint (List repository activities)

        Lists a detailed history of changes to a repository, such as pushes, merges, force pushes, and branch changes, and associates these changes with commits and users.

        For more information about viewing repository activity,
        see "Viewing activity and data for your repository (https://docs.github.com/repositories/viewing-activity-and-data-for-your-repository)."

        Endpoint: GET /repos/{owner}/{repo}/activity
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results before this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results after this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ after ]

    .PARAMETER Ref
        The Git reference for the activities you want to list.

        The 'ref' for a branch can be formatted either as 'refs/heads/BRANCH_NAME' or 'BRANCH_NAME', where 'BRANCH_NAME' is the name of your branch.

        Query parameter [ ref ]

    .PARAMETER Actor
        The GitHub username to use to filter by the actor who performed the activity.

        Query parameter [ actor ]

    .PARAMETER TimePeriod
        The time period to filter by.

        For example, 'day' will filter for activity that occurred in the past 24 hours, and 'week' will filter for activity that occurred in the past 7 days (168 hours).

        Query parameter [ time_period ]

        Allowed values:
        'day', 'week', 'month', 'quarter', 'year'

    .PARAMETER ActivityType
        The activity type to filter by.

        For example, you can choose to filter by "force_push", to see all force pushes to the repository.

        Query parameter [ activity_type ]

        Allowed values:
        'push', 'force_push', 'branch_creation', 'branch_deletion', 'pr_merge', 'merge_queue_merge'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryActivities -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/activity

    .EXAMPLE
        Get-GitHubRepositoryActivities -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-activities
        Category: repos / repos

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#list-repository-activities
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryActivities.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryActivities')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [long]$PerPage,

        [string]$Before,

        [string]$After,

        [string]$Ref,

        [string]$Actor,

        [ValidateSet('day', 'week', 'month', 'quarter', 'year')]
        [string]$TimePeriod,

        [ValidateSet('push', 'force_push', 'branch_creation', 'branch_deletion', 'pr_merge', 'merge_queue_merge')]
        [string]$ActivityType,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Direction = 'direction'; PerPage = 'per_page'; Before = 'before'; After = 'after'; Ref = 'ref'; Actor = 'actor'; TimePeriod = 'time_period'; ActivityType = 'activity_type' }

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
            Path        = '/repos/{owner}/{repo}/activity'
            OperationId = 'repos/list-activities'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
