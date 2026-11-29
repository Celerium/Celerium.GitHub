function Get-GitHubRepositoryCodeFrequencyStats {
<#
    .SYNOPSIS
        Get the weekly commit activity

    .DESCRIPTION
        The Get-GitHubRepositoryCodeFrequencyStats cmdlet invokes the GET method of the /repos/{owner}/{repo}/stats/code_frequency endpoint (Get the weekly commit activity)

        Returns a weekly aggregate of the number of additions and deletions pushed to a repository.
        [!NOTE]
        This endpoint can only be used for repositories with fewer than 10,000 commits. If the repository contains 10,000 or more commits, a 422 status code will be returned.

        Endpoint: GET /repos/{owner}/{repo}/stats/code_frequency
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
        Get-GitHubRepositoryCodeFrequencyStats -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/stats/code_frequency

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-code-frequency-stats
        Category: metrics / statistics

    .LINK
        https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-activity
        https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCodeFrequencyStats.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCodeFrequencyStats')]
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
            Path        = '/repos/{owner}/{repo}/stats/code_frequency'
            OperationId = 'repos/get-code-frequency-stats'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
