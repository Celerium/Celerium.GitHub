function Get-GitHubRepositoryCommitActivityStats {
<#
    .SYNOPSIS
        Get the last year of commit activity

    .DESCRIPTION
        The Get-GitHubRepositoryCommitActivityStats cmdlet invokes the GET method of the /repos/{owner}/{repo}/stats/commit_activity endpoint (Get the last year of commit activity)

        Returns the last year of commit activity grouped by week. The 'days' array is a group of commits per day, starting on 'Sunday'.

        Endpoint: GET /repos/{owner}/{repo}/stats/commit_activity
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryCommitActivityStats -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/stats/commit_activity

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-commit-activity-stats
        Category: metrics / statistics

    .LINK
        https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-last-year-of-commit-activity
        https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCommitActivityStats.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCommitActivityStats')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/stats/commit_activity'
            OperationId = 'repos/get-commit-activity-stats'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
