function Get-GitHubRepositoryContributorsStats {
<#
    .SYNOPSIS
        Get all contributor commit activity

    .DESCRIPTION
        The Get-GitHubRepositoryContributorsStats cmdlet invokes the GET method of the /repos/{owner}/{repo}/stats/contributors endpoint (Get all contributor commit activity)

        Returns the 'total' number of commits authored by the contributor. In addition, the response includes a Weekly Hash ('weeks' array) with the following information:

        - 'w' - Start of the week, given as a Unix timestamp (https://en.wikipedia.org/wiki/Unix_time).
        - 'a' - Number of additions
        - 'd' - Number of deletions
        - 'c' - Number of commits
        [!NOTE]
        This endpoint will return '0' values for all addition and deletion counts in repositories with 10,000 or more commits.

        Endpoint: GET /repos/{owner}/{repo}/stats/contributors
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
        Get-GitHubRepositoryContributorsStats -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/stats/contributors

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-contributors-stats
        Category: metrics / statistics

    .LINK
        https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-all-contributor-commit-activity
        https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryContributorsStats.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryContributorsStats')]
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
            Path        = '/repos/{owner}/{repo}/stats/contributors'
            OperationId = 'repos/get-contributors-stats'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
