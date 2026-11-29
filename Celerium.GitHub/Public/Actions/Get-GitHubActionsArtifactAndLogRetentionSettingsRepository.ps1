function Get-GitHubActionsArtifactAndLogRetentionSettingsRepository {
<#
    .SYNOPSIS
        Get artifact and log retention settings for a repository

    .DESCRIPTION
        The Get-GitHubActionsArtifactAndLogRetentionSettingsRepository cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention endpoint (Get artifact and log retention settings for a repository)

        Gets retention settings for checks, workflow runs, commit statuses, artifacts, and logs for a repository.

        Checks include check suites, check runs, and check annotations. These settings also apply to checks and commit statuses created by third-party integrations, and are not limited to data created by GitHub Actions.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention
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
        Get-GitHubActionsArtifactAndLogRetentionSettingsRepository -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/get-artifact-and-log-retention-settings-repository
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-artifact-and-log-retention-settings-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsArtifactAndLogRetentionSettingsRepository.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsArtifactAndLogRetentionSettingsRepository')]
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
            Path        = '/repos/{owner}/{repo}/actions/permissions/artifact-and-log-retention'
            OperationId = 'actions/get-artifact-and-log-retention-settings-repository'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
