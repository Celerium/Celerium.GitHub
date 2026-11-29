function Get-GitHubActionsCacheRetentionLimitForRepository {
<#
    .SYNOPSIS
        Get GitHub Actions cache retention limit for a repository

    .DESCRIPTION
        The Get-GitHubActionsCacheRetentionLimitForRepository cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/cache/retention-limit endpoint (Get GitHub Actions cache retention limit for a repository)

        Gets GitHub Actions cache retention limit for a repository. This determines how long caches will be retained for, if
        not manually removed or evicted due to size constraints.

        OAuth tokens and personal access tokens (classic) need the 'admin:repository' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/actions/cache/retention-limit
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
        Get-GitHubActionsCacheRetentionLimitForRepository -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/actions/cache/retention-limit

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-actions-cache-retention-limit-for-repository
        Category: actions / cache

    .LINK
        https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCacheRetentionLimitForRepository.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsCacheRetentionLimitForRepository')]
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
            Path        = '/repos/{owner}/{repo}/actions/cache/retention-limit'
            OperationId = 'actions/get-actions-cache-retention-limit-for-repository'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
