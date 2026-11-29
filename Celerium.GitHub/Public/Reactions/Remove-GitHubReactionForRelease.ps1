function Remove-GitHubReactionForRelease {
<#
    .SYNOPSIS
        Delete a release reaction

    .DESCRIPTION
        The Remove-GitHubReactionForRelease cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/releases/{release_id}/reactions/{reaction_id} endpoint (Delete a release reaction)

        [!NOTE]
        You can also specify a repository by 'repository_id' using the route 'DELETE /repositories/:repository_id/releases/:release_id/reactions/:reaction_id'.

        Delete a reaction to a release (https://docs.github.com/rest/releases/releases#get-a-release).

        Endpoint: DELETE /repos/{owner}/{repo}/releases/{release_id}/reactions/{reaction_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER ReleaseId
        The unique identifier of the release.

        Path parameter [ release_id ]

    .PARAMETER ReactionId
        The unique identifier of the reaction.

        Path parameter [ reaction_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubReactionForRelease -Owner 'octocat' -Repo 'Hello-World' -ReleaseId 1 -ReactionId 1

        Invokes DELETE /repos/{owner}/{repo}/releases/{release_id}/reactions/{reaction_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: reactions/delete-for-release
        Category: reactions / reactions

    .LINK
        https://docs.github.com/rest/reactions/reactions?apiVersion=2026-03-10#delete-a-release-reaction
        https://celerium.github.io/Celerium.GitHub/site/Reactions/Remove-GitHubReactionForRelease.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveReactionForRelease')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ReleaseId,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$ReactionId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; ReleaseId = 'release_id'; ReactionId = 'reaction_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/releases/{release_id}/reactions/{reaction_id}'
            OperationId = 'reactions/delete-for-release'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a release reaction')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
