function Get-GitHubRepositoryIssueTypes {
<#
    .SYNOPSIS
        List issue types for a repository

    .DESCRIPTION
        The Get-GitHubRepositoryIssueTypes cmdlet invokes the GET method of the /repos/{owner}/{repo}/issue-types endpoint (List issue types for a repository)

        Lists enabled issue types inherited from the repository owner.
        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.
        Fine-grained access tokens require the "Metadata" repository permission (read).

        Endpoint: GET /repos/{owner}/{repo}/issue-types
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
        Get-GitHubRepositoryIssueTypes -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/issue-types

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-issue-types
        Category: repos / issue-types

    .LINK
        https://docs.github.com/rest/repos/issue-types?apiVersion=2026-03-10#list-issue-types-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryIssueTypes.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryIssueTypes')]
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
            Path        = '/repos/{owner}/{repo}/issue-types'
            OperationId = 'repos/list-issue-types'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
