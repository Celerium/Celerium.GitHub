function Remove-GitHubIssueArtifact {
<#
    .SYNOPSIS
        Delete an issue artifact

    .DESCRIPTION
        The Remove-GitHubIssueArtifact cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number} endpoint (Delete an issue artifact)

        Permanently deletes an artifact attached to an issue.

        Deleting an artifact requires permission to update the issue.

        The request can return '403' if the repository is read-only or locked, or a
        GitHub App installation has only 'issues: read' permission.

        Endpoint: DELETE /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER IssueNumber
        The number that identifies the issue.

        Path parameter [ issue_number ]

    .PARAMETER ArtifactNumber
        The artifact number within the issue.

        Path parameter [ artifact_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubIssueArtifact -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -ArtifactNumber 1

        Invokes DELETE /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/delete-issue-artifact
        Category: issues / artifacts

    .LINK
        https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#delete-an-issue-artifact
        https://celerium.github.io/Celerium.GitHub/site/Issues/Remove-GitHubIssueArtifact.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveIssueArtifact')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$ArtifactNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number'; ArtifactNumber = 'artifact_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}'
            OperationId = 'issues/delete-issue-artifact'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an issue artifact')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
