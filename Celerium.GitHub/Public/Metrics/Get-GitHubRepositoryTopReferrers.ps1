function Get-GitHubRepositoryTopReferrers {
<#
    .SYNOPSIS
        Get top referral sources

    .DESCRIPTION
        The Get-GitHubRepositoryTopReferrers cmdlet invokes the GET method of the /repos/{owner}/{repo}/traffic/popular/referrers endpoint (Get top referral sources)

        Get the top 10 referrers over the last 14 days.

        Endpoint: GET /repos/{owner}/{repo}/traffic/popular/referrers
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
        Get-GitHubRepositoryTopReferrers -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/traffic/popular/referrers

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-top-referrers
        Category: metrics / traffic

    .LINK
        https://docs.github.com/rest/metrics/traffic?apiVersion=2026-03-10#get-top-referral-sources
        https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryTopReferrers.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryTopReferrers')]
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
            Path        = '/repos/{owner}/{repo}/traffic/popular/referrers'
            OperationId = 'repos/get-top-referrers'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
