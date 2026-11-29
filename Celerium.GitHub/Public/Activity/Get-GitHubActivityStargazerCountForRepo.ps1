function Get-GitHubActivityStargazerCountForRepo {
<#
    .SYNOPSIS
        Get stargazer count

    .DESCRIPTION
        The Get-GitHubActivityStargazerCountForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/stargazers/count endpoint (Get stargazer count)

        Gets the current number of users who have starred the repository. Users who previously starred the repository but later removed their star are not included.

        Endpoint: GET /repos/{owner}/{repo}/stargazers/count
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
        Get-GitHubActivityStargazerCountForRepo -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/stargazers/count

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/get-stargazer-count-for-repo
        Category: activity / starring

    .LINK
        https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#get-stargazer-count
        https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityStargazerCountForRepo.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActivityStargazerCountForRepo')]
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
            Path        = '/repos/{owner}/{repo}/stargazers/count'
            OperationId = 'activity/get-stargazer-count-for-repo'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
