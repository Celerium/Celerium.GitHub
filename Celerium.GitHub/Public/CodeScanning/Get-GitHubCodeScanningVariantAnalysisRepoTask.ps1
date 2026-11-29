function Get-GitHubCodeScanningVariantAnalysisRepoTask {
<#
    .SYNOPSIS
        Get the analysis status of a repository in a CodeQL variant analysis

    .DESCRIPTION
        The Get-GitHubCodeScanningVariantAnalysisRepoTask cmdlet invokes the GET method of the /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeql_variant_analysis_id}/repos/{repo_owner}/{repo_name} endpoint (Get the analysis status of a repository in a CodeQL variant analysis)

        Gets the analysis status of a repository in a CodeQL variant analysis.

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

        Endpoint: GET /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeql_variant_analysis_id}/repos/{repo_owner}/{repo_name}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the controller repository.

        Path parameter [ repo ]

    .PARAMETER CodeqlVariantAnalysisId
        The ID of the variant analysis.

        Path parameter [ codeql_variant_analysis_id ]

    .PARAMETER RepoOwner
        The account owner of the variant analysis repository. The name is not case sensitive.

        Path parameter [ repo_owner ]

    .PARAMETER RepoName
        The name of the variant analysis repository.

        Path parameter [ repo_name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeScanningVariantAnalysisRepoTask -Owner 'octocat' -Repo 'Hello-World' -CodeqlVariantAnalysisId 1 -RepoOwner '<repo_owner>' -RepoName '<repo_name>'

        Invokes GET /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeql_variant_analysis_id}/repos/{repo_owner}/{repo_name}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/get-variant-analysis-repo-task
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-analysis-status-of-a-repository-in-a-codeql-variant-analysis
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningVariantAnalysisRepoTask.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeScanningVariantAnalysisRepoTask')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$CodeqlVariantAnalysisId,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$RepoOwner,

        [Parameter(Mandatory, Position = 4, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$RepoName,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; CodeqlVariantAnalysisId = 'codeql_variant_analysis_id'; RepoOwner = 'repo_owner'; RepoName = 'repo_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeql_variant_analysis_id}/repos/{repo_owner}/{repo_name}'
            OperationId = 'code-scanning/get-variant-analysis-repo-task'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
