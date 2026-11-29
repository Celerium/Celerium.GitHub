function Get-GitHubDependencyGraphDiffRange {
<#
    .SYNOPSIS
        Get a diff of the dependencies between commits

    .DESCRIPTION
        The Get-GitHubDependencyGraphDiffRange cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependency-graph/compare/{basehead} endpoint (Get a diff of the dependencies between commits)

        Gets the diff of the dependency changes between two commits of a repository, based on the changes to the dependency manifests made in those commits.

        Endpoint: GET /repos/{owner}/{repo}/dependency-graph/compare/{basehead}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Basehead
        The base and head Git revisions to compare. The Git revisions will be resolved to commit SHAs. Named revisions will be resolved to their corresponding HEAD commits, and an appropriate merge base will be determined. This parameter expects the format '{base}...{head}'.

        Path parameter [ basehead ]

    .PARAMETER Name
        The full path, relative to the repository root, of the dependency manifest file.

        Query parameter [ name ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubDependencyGraphDiffRange -Owner 'octocat' -Repo 'Hello-World' -Basehead '<basehead>'

        Invokes GET /repos/{owner}/{repo}/dependency-graph/compare/{basehead}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependency-graph/diff-range
        Category: dependency-graph / dependency-review

    .LINK
        https://docs.github.com/rest/dependency-graph/dependency-review?apiVersion=2026-03-10#get-a-diff-of-the-dependencies-between-commits
        https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphDiffRange.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependencyGraphDiffRange')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Basehead,

        [string]$Name,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Basehead = 'basehead' }
        $QueryMap = @{ Name = 'name' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/dependency-graph/compare/{basehead}'
            OperationId = 'dependency-graph/diff-range'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
