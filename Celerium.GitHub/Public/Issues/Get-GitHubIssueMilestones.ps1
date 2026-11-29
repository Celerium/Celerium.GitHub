function Get-GitHubIssueMilestones {
<#
    .SYNOPSIS
        List milestones

    .DESCRIPTION
        The Get-GitHubIssueMilestones cmdlet invokes the GET method of the /repos/{owner}/{repo}/milestones endpoint (List milestones)

        Lists milestones for a repository.

        Endpoint: GET /repos/{owner}/{repo}/milestones
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER State
        The state of the milestone. Either 'open', 'closed', or 'all'.

        Query parameter [ state ]

        Default value: open

        Allowed values:
        'open', 'closed', 'all'

    .PARAMETER Sort
        What to sort results by. Either 'due_on' or 'completeness'.

        Query parameter [ sort ]

        Default value: due_on

        Allowed values:
        'due_on', 'completeness'

    .PARAMETER Direction
        The direction of the sort. Either 'asc' or 'desc'.

        Query parameter [ direction ]

        Default value: asc

        Allowed values:
        'asc', 'desc'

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
        Get-GitHubIssueMilestones -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/milestones

    .EXAMPLE
        Get-GitHubIssueMilestones -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/list-milestones
        Category: issues / milestones

    .LINK
        https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#list-milestones
        https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueMilestones.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHIssueMilestones')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [ValidateSet('open', 'closed', 'all')]
        [string]$State,

        [ValidateSet('due_on', 'completeness')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ State = 'state'; Sort = 'sort'; Direction = 'direction'; PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/repos/{owner}/{repo}/milestones'
            OperationId = 'issues/list-milestones'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
