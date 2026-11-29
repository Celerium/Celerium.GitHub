function Get-GitHubActionsArtifact {
<#
    .SYNOPSIS
        Get an artifact

    .DESCRIPTION
        The Get-GitHubActionsArtifact cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/artifacts/{artifact_id} endpoint (Get an artifact)

        Gets a specific artifact for a workflow run.

        Anyone with read access to the repository can use this endpoint.

        If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/actions/artifacts/{artifact_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER ArtifactId
        The unique identifier of the artifact.

        Path parameter [ artifact_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsArtifact -Owner 'octocat' -Repo 'Hello-World' -ArtifactId 1

        Invokes GET /repos/{owner}/{repo}/actions/artifacts/{artifact_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-artifact
        Category: actions / artifacts

    .LINK
        https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#get-an-artifact
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsArtifact.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsArtifact')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$ArtifactId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; ArtifactId = 'artifact_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/actions/artifacts/{artifact_id}'
            OperationId = 'actions/get-artifact'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
