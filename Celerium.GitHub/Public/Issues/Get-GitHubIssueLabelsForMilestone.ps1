function Get-GitHubIssueLabelsForMilestone {
<#
    .SYNOPSIS
        List labels for issues in a milestone

    .DESCRIPTION
        The Get-GitHubIssueLabelsForMilestone cmdlet invokes the GET method of the /repos/{owner}/{repo}/milestones/{milestone_number}/labels endpoint (List labels for issues in a milestone)

        Lists labels for issues in a milestone.

        Endpoint: GET /repos/{owner}/{repo}/milestones/{milestone_number}/labels
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER MilestoneNumber
        The number that identifies the milestone.

        Path parameter [ milestone_number ]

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
        Get-GitHubIssueLabelsForMilestone -Owner 'octocat' -Repo 'Hello-World' -MilestoneNumber 1

        Invokes GET /repos/{owner}/{repo}/milestones/{milestone_number}/labels

    .EXAMPLE
        Get-GitHubIssueLabelsForMilestone -Owner 'octocat' -Repo 'Hello-World' -MilestoneNumber 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/list-labels-for-milestone
        Category: issues / labels

    .LINK
        https://docs.github.com/rest/issues/labels?apiVersion=2026-03-10#list-labels-for-issues-in-a-milestone
        https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueLabelsForMilestone.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHIssueLabelsForMilestone')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$MilestoneNumber,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; MilestoneNumber = 'milestone_number' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/repos/{owner}/{repo}/milestones/{milestone_number}/labels'
            OperationId = 'issues/list-labels-for-milestone'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
