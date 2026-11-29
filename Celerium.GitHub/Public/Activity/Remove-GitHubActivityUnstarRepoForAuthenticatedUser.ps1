function Remove-GitHubActivityUnstarRepoForAuthenticatedUser {
<#
    .SYNOPSIS
        Unstar a repository for the authenticated user

    .DESCRIPTION
        The Remove-GitHubActivityUnstarRepoForAuthenticatedUser cmdlet invokes the DELETE method of the /user/starred/{owner}/{repo} endpoint (Unstar a repository for the authenticated user)

        Unstar a repository that the authenticated user has previously starred.

        Endpoint: DELETE /user/starred/{owner}/{repo}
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
        Remove-GitHubActivityUnstarRepoForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World'

        Invokes DELETE /user/starred/{owner}/{repo}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: activity/unstar-repo-for-authenticated-user
        Category: activity / starring
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#unstar-a-repository-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityUnstarRepoForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActivityUnstarRepoForAuthenticatedUser')]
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
            Method      = 'DELETE'
            Path        = '/user/starred/{owner}/{repo}'
            OperationId = 'activity/unstar-repo-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Unstar a repository for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
