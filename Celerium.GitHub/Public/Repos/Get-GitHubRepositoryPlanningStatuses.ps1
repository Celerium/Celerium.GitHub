function Get-GitHubRepositoryPlanningStatuses {
<#
    .SYNOPSIS
        List planning statuses for a repository

    .DESCRIPTION
        The Get-GitHubRepositoryPlanningStatuses cmdlet invokes the GET method of the /repos/{owner}/{repo}/planning-statuses endpoint (List planning statuses for a repository)

        Lists the selectable planning statuses available.
        Planning statuses are returned in deterministic display order:
        Backlog, Todo, In progress, In review, Done, Not planned, and Duplicate.
        Clients should expect new keys to be added.
        Returns '404 Not Found' when issue statuses aren't available in the repository.
        [!NOTE]
        Issue statuses are in preview and subject to change. They're only available to accounts enrolled in the preview.

        You need read access to the repository's issues to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope
        to use this endpoint with a private repository.

        Fine-grained access tokens require the "Issues" repository permission (read).

        Endpoint: GET /repos/{owner}/{repo}/planning-statuses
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
        Get-GitHubRepositoryPlanningStatuses -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/planning-statuses

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-planning-statuses
        Category: repos / planning-statuses

    .LINK
        https://docs.github.com/rest/repos/planning-statuses?apiVersion=2026-03-10#list-planning-statuses-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryPlanningStatuses.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryPlanningStatuses')]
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
            Path        = '/repos/{owner}/{repo}/planning-statuses'
            OperationId = 'repos/list-planning-statuses'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
