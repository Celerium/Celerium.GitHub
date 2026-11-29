function Get-GitHubIssueMilestone {
<#
    .SYNOPSIS
        Get a milestone

    .DESCRIPTION
        The Get-GitHubIssueMilestone cmdlet invokes the GET method of the /repos/{owner}/{repo}/milestones/{milestone_number} endpoint (Get a milestone)

        Gets a milestone using the given milestone number.

        Endpoint: GET /repos/{owner}/{repo}/milestones/{milestone_number}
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubIssueMilestone -Owner 'octocat' -Repo 'Hello-World' -MilestoneNumber 1

        Invokes GET /repos/{owner}/{repo}/milestones/{milestone_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/get-milestone
        Category: issues / milestones

    .LINK
        https://docs.github.com/rest/issues/milestones?apiVersion=2026-03-10#get-a-milestone
        https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueMilestone.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHIssueMilestone')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$MilestoneNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; MilestoneNumber = 'milestone_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/milestones/{milestone_number}'
            OperationId = 'issues/get-milestone'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
