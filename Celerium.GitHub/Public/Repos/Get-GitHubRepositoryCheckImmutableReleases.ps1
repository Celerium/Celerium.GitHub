function Get-GitHubRepositoryCheckImmutableReleases {
<#
    .SYNOPSIS
        Check if immutable releases are enabled for a repository

    .DESCRIPTION
        The Get-GitHubRepositoryCheckImmutableReleases cmdlet invokes the GET method of the /repos/{owner}/{repo}/immutable-releases endpoint (Check if immutable releases are enabled for a repository)

        Shows whether immutable releases are enabled or disabled. Also identifies whether immutability is being
        enforced by the repository owner. The authenticated user must have admin read access to the repository.

        Endpoint: GET /repos/{owner}/{repo}/immutable-releases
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
        Get-GitHubRepositoryCheckImmutableReleases -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/immutable-releases

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/check-immutable-releases
        Category: repos / repos

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-immutable-releases-are-enabled-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryCheckImmutableReleases.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCheckImmutableReleases')]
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
            Path        = '/repos/{owner}/{repo}/immutable-releases'
            OperationId = 'repos/check-immutable-releases'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
