function Get-GitHubRepositoryCheckAutomatedSecurityFixes {
<#
    .SYNOPSIS
        Check if Dependabot security updates are enabled for a repository

    .DESCRIPTION
        The Get-GitHubRepositoryCheckAutomatedSecurityFixes cmdlet invokes the GET method of the /repos/{owner}/{repo}/automated-security-fixes endpoint (Check if Dependabot security updates are enabled for a repository)

        Shows whether Dependabot security updates are enabled, disabled or paused for a repository. The authenticated user must have admin read access to the repository. For more information, see "Configuring Dependabot security updates (https://docs.github.com/articles/configuring-automated-security-fixes)".

        Endpoint: GET /repos/{owner}/{repo}/automated-security-fixes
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
        Get-GitHubRepositoryCheckAutomatedSecurityFixes -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/automated-security-fixes

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/check-automated-security-fixes
        Category: repos / repos

    .LINK
        https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#check-if-dependabot-security-updates-are-enabled-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryCheckAutomatedSecurityFixes.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCheckAutomatedSecurityFixes')]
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
            Path        = '/repos/{owner}/{repo}/automated-security-fixes'
            OperationId = 'repos/check-automated-security-fixes'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
