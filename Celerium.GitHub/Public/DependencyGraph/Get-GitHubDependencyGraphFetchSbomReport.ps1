function Get-GitHubDependencyGraphFetchSbomReport {
<#
    .SYNOPSIS
        Fetch a software bill of materials (SBOM) for a repository.

    .DESCRIPTION
        The Get-GitHubDependencyGraphFetchSbomReport cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid} endpoint (Fetch a software bill of materials (SBOM) for a repository.)

        Fetches a previously generated software bill of materials (SBOM) for a repository.
        When the SBOM is ready, the response is a 302 redirect to a temporary download URL for the SBOM in SPDX JSON format.
        The generated SBOM report may be retained for up to one week from the original request.
        The temporary download URL returned by this endpoint expires separately, and its expiry is set when the fetch request is made.

        Endpoint: GET /repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER SbomUuid
        The unique identifier of the SBOM export.

        Path parameter [ sbom_uuid ]

    .PARAMETER OutFile
        The path of the file the downloaded content is saved to. A file info object is returned

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubDependencyGraphFetchSbomReport -Owner 'octocat' -Repo 'Hello-World' -SbomUuid '<sbom_uuid>'

        Invokes GET /repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid}

    .EXAMPLE
        Get-GitHubDependencyGraphFetchSbomReport -Owner 'octocat' -Repo 'Hello-World' -SbomUuid '<sbom_uuid>' -OutFile '.\download.bin'

        Saves the downloaded content to a file

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependency-graph/fetch-sbom-report
        Category: dependency-graph / sboms

    .LINK
        https://docs.github.com/rest/dependency-graph/sboms?apiVersion=2026-03-10#fetch-a-software-bill-of-materials-sbom-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/Get-GitHubDependencyGraphFetchSbomReport.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependencyGraphFetchSbomReport')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SbomUuid,

        [string]$OutFile,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; SbomUuid = 'sbom_uuid' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid}'
            OperationId = 'dependency-graph/fetch-sbom-report'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept', 'OutFile') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
