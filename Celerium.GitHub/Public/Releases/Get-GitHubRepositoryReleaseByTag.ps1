function Get-GitHubRepositoryReleaseByTag {
<#
    .SYNOPSIS
        Get a release by tag name

    .DESCRIPTION
        The Get-GitHubRepositoryReleaseByTag cmdlet invokes the GET method of the /repos/{owner}/{repo}/releases/tags/{tag} endpoint (Get a release by tag name)

        Get a published release with the specified tag.

        Endpoint: GET /repos/{owner}/{repo}/releases/tags/{tag}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Tag
        tag parameter

        Path parameter [ tag ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryReleaseByTag -Owner 'octocat' -Repo 'Hello-World' -Tag '<tag>'

        Invokes GET /repos/{owner}/{repo}/releases/tags/{tag}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-release-by-tag
        Category: releases / releases

    .LINK
        https://docs.github.com/rest/releases/releases?apiVersion=2026-03-10#get-a-release-by-tag-name
        https://celerium.github.io/Celerium.GitHub/site/Releases/Get-GitHubRepositoryReleaseByTag.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryReleaseByTag')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Tag,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Tag = 'tag' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/releases/tags/{tag}'
            OperationId = 'repos/get-release-by-tag'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
