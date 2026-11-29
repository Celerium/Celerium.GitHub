function Get-GitHubCopilotRepositoryCodeReviewSettings {
<#
    .SYNOPSIS
        Get Copilot code review settings for a repository

    .DESCRIPTION
        The Get-GitHubCopilotRepositoryCodeReviewSettings cmdlet invokes the GET method of the /repos/{owner}/{repo}/copilot/code-review/settings endpoint (Get Copilot code review settings for a repository)

        Gets the Copilot code review settings for a repository. These settings tune how Copilot code review
        reviews pull requests in the repository. They do not enable Copilot code review.

        'review_effort.configured' is 'null' when the repository inherits its review effort from the organization,
        the enterprise, or GitHub's default. 'review_effort.effective' is the review effort that reviews use when the
        requester and the pull request do not choose one. Only review efforts available for the repository are reported;
        when reviews would use an unavailable effort, 'review_effort.effective' is the review effort they would use without it.

        Repository administrators can use this endpoint.
        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/copilot/code-review/settings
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
        Get-GitHubCopilotRepositoryCodeReviewSettings -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/copilot/code-review/settings

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/get-repository-code-review-settings
        Category: copilot / copilot-code-review

    .LINK
        https://docs.github.com/rest/copilot/copilot-code-review?apiVersion=2026-03-10#get-copilot-code-review-settings-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotRepositoryCodeReviewSettings.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotRepositoryCodeReviewSettings')]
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
            Path        = '/repos/{owner}/{repo}/copilot/code-review/settings'
            OperationId = 'copilot/get-repository-code-review-settings'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
