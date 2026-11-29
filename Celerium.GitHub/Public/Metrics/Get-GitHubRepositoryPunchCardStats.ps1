function Get-GitHubRepositoryPunchCardStats {
<#
    .SYNOPSIS
        Get the hourly commit count for each day

    .DESCRIPTION
        The Get-GitHubRepositoryPunchCardStats cmdlet invokes the GET method of the /repos/{owner}/{repo}/stats/punch_card endpoint (Get the hourly commit count for each day)

        Each array contains the day number, hour number, and number of commits:

        - '0-6': Sunday - Saturday
        - '0-23': Hour of day
        - Number of commits

        For example, '[2, 14, 25]' indicates that there were 25 total commits, during the 2:00pm hour on Tuesdays. All times are based on the time zone of individual commits.

        Endpoint: GET /repos/{owner}/{repo}/stats/punch_card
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
        Get-GitHubRepositoryPunchCardStats -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/stats/punch_card

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-punch-card-stats
        Category: metrics / statistics

    .LINK
        https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-hourly-commit-count-for-each-day
        https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryPunchCardStats.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryPunchCardStats')]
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
            Path        = '/repos/{owner}/{repo}/stats/punch_card'
            OperationId = 'repos/get-punch-card-stats'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
