function Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment {
<#
    .SYNOPSIS
        Get a repository advisory comment

    .DESCRIPTION
        The Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment cmdlet invokes the GET method of the /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id} endpoint (Get a repository advisory comment)

        Get a comment on a repository security advisory using the comment's ID.

        Advisory collaborators can view all non-confidential comments on advisories they have access to.
        Other users can only view comments that are not considered internal.

        GitHub Apps and fine-grained personal access tokens with the 'repository_advisories: read' permission can view all non-confidential comments, including internal comments.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repository_advisories:read' scope to get a comment on a security advisory in a private repository, or any unpublished security advisory that the authenticated user has access to.

        Endpoint: GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER GhsaId
        The GHSA (GitHub Security Advisory) identifier of the advisory.

        Path parameter [ ghsa_id ]

    .PARAMETER CommentId
        The unique identifier of the comment.

        Path parameter [ comment_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment -Owner 'octocat' -Repo 'Hello-World' -GhsaId '<ghsa_id>' -CommentId 1

        Invokes GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/get-repository-advisory-comment
        Category: security-advisories / repository-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#get-a-repository-advisory-comment
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecurityAdvisoryRepositoryAdvisoryComment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$GhsaId,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$CommentId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; GhsaId = 'ghsa_id'; CommentId = 'comment_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}'
            OperationId = 'security-advisories/get-repository-advisory-comment'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
