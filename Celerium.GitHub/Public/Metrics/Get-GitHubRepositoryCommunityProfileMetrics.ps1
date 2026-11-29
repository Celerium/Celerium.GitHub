function Get-GitHubRepositoryCommunityProfileMetrics {
<#
    .SYNOPSIS
        Get community profile metrics

    .DESCRIPTION
        The Get-GitHubRepositoryCommunityProfileMetrics cmdlet invokes the GET method of the /repos/{owner}/{repo}/community/profile endpoint (Get community profile metrics)

        Returns all community profile metrics for a repository. The repository cannot be a fork.

        The returned metrics include an overall health score, the repository description, the presence of documentation, the
        detected code of conduct, the detected license, and the presence of ISSUE\_TEMPLATE, PULL\_REQUEST\_TEMPLATE,
        README, and CONTRIBUTING files.

        The 'health_percentage' score is defined as a percentage of how many of
        the recommended community health files are present. For more information, see
        "About community profiles for public repositories (https://docs.github.com/communities/setting-up-your-project-for-healthy-contributions/about-community-profiles-for-public-repositories)."

        'content_reports_enabled' is only returned for organization-owned repositories.

        Endpoint: GET /repos/{owner}/{repo}/community/profile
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
        Get-GitHubRepositoryCommunityProfileMetrics -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/community/profile

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-community-profile-metrics
        Category: metrics / community

    .LINK
        https://docs.github.com/rest/metrics/community?apiVersion=2026-03-10#get-community-profile-metrics
        https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCommunityProfileMetrics.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCommunityProfileMetrics')]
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
            Path        = '/repos/{owner}/{repo}/community/profile'
            OperationId = 'repos/get-community-profile-metrics'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
