function Get-GitHubDependencyGraphExportSbom {
<#
    .SYNOPSIS
        Export a software bill of materials (SBOM) for a repository.

    .DESCRIPTION
        The Get-GitHubDependencyGraphExportSbom cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependency-graph/sbom endpoint (Export a software bill of materials (SBOM) for a repository.)

        [!WARNING]
        Closing down notice: This operation is closing down and will not be accessible after November 13, 2026. Please migrate to the asynchronous flow. Use "Request generation of a software bill of materials (SBOM) for a repository (https://docs.github.com/rest/dependency-graph/sboms#request-generation-of-a-software-bill-of-materials-sbom-for-a-repository)" to trigger the report, then "Fetch a software bill of materials (SBOM) for a repository (https://docs.github.com/rest/dependency-graph/sboms#fetch-a-software-bill-of-materials-sbom-for-a-repository)" to retrieve it. For more information, see the changelog (https://github.blog/changelog/2026-05-12-synchronous-sbom-api-deprecated/).

        Exports the software bill of materials (SBOM) for a repository in SPDX JSON format.

        Endpoint: GET /repos/{owner}/{repo}/dependency-graph/sbom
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
        Get-GitHubDependencyGraphExportSbom -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/dependency-graph/sbom

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependency-graph/export-sbom
        Category: dependency-graph / sboms
        Deprecated: this endpoint is deprecated by GitHub

    .LINK
        https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#export-a-software-bill-of-materials-sbom-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphExportSbom.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependencyGraphExportSbom')]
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

        Write-Warning 'The GET /repos/{owner}/{repo}/dependency-graph/sbom endpoint is deprecated by GitHub'

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/dependency-graph/sbom'
            OperationId = 'dependency-graph/export-sbom'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
