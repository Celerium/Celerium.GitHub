function Get-GitHubDependencyGraphGenerateSbomReport {
<#
    .SYNOPSIS
        Request generation of a software bill of materials (SBOM) for a repository.

    .DESCRIPTION
        The Get-GitHubDependencyGraphGenerateSbomReport cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependency-graph/sbom/generate-report endpoint (Request generation of a software bill of materials (SBOM) for a repository.)

        Triggers a job to generate a software bill of materials (SBOM) for a repository in SPDX JSON format.

        Endpoint: GET /repos/{owner}/{repo}/dependency-graph/sbom/generate-report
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
        Get-GitHubDependencyGraphGenerateSbomReport -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/dependency-graph/sbom/generate-report

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependency-graph/generate-sbom-report
        Category: dependency-graph / sboms

    .LINK
        https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#request-generation-of-a-software-bill-of-materials-sbom-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphGenerateSbomReport.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependencyGraphGenerateSbomReport')]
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
            Path        = '/repos/{owner}/{repo}/dependency-graph/sbom/generate-report'
            OperationId = 'dependency-graph/generate-sbom-report'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
