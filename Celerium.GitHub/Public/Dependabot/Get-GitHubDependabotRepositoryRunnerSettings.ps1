function Get-GitHubDependabotRepositoryRunnerSettings {
<#
    .SYNOPSIS
        Get repository Dependabot runner settings

    .DESCRIPTION
        The Get-GitHubDependabotRepositoryRunnerSettings cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependabot/runner-settings endpoint (Get repository Dependabot runner settings)

        Gets the runner Dependabot uses for this repository: standard GitHub-hosted
        runners, or labeled runners with their labels and optional runner group. The
        response matches the repository's code security settings page.

        Labeled runners take effect only for private and internal repositories with
        GitHub Actions enabled. Otherwise, the response shows 'standard'.

        Repository administrators and users who can manage security products for the
        repository can use this endpoint. OAuth app tokens and personal access tokens
        (classic) require the 'repo' scope for both public and private repositories.
        GitHub App tokens and fine-grained personal access tokens require repository
        Administration read permission. Workflow 'GITHUB_TOKEN' access is not supported.

        Endpoint: GET /repos/{owner}/{repo}/dependabot/runner-settings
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
        Get-GitHubDependabotRepositoryRunnerSettings -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/dependabot/runner-settings

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/get-repository-runner-settings
        Category: dependabot / runner-settings

    .LINK
        https://docs.github.com/rest/dependabot/runner-settings?apiVersion=2026-03-10#get-repository-dependabot-runner-settings
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryRunnerSettings.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependabotRepositoryRunnerSettings')]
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
            Path        = '/repos/{owner}/{repo}/dependabot/runner-settings'
            OperationId = 'dependabot/get-repository-runner-settings'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
