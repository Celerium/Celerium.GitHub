function Get-GitHubRepositoryCustomPropertiesForReposGetRepositoryValues {
<#
    .SYNOPSIS
        Get all custom property values for a repository

    .DESCRIPTION
        The Get-GitHubRepositoryCustomPropertiesForReposGetRepositoryValues cmdlet invokes the GET method of the /repos/{owner}/{repo}/properties/values endpoint (Get all custom property values for a repository)

        Gets all custom property values that are set for a repository.
        Users with read access to the repository can use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/properties/values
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
        Get-GitHubRepositoryCustomPropertiesForReposGetRepositoryValues -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/properties/values

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/custom-properties-for-repos-get-repository-values
        Category: repos / custom-properties

    .LINK
        https://docs.github.com/rest/repos/custom-properties?apiVersion=2026-03-10#get-all-custom-property-values-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Repos/Get-GitHubRepositoryCustomPropertiesForReposGetRepositoryValues.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCustomPropertiesForReposGetRepositoryValues')]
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
            Path        = '/repos/{owner}/{repo}/properties/values'
            OperationId = 'repos/custom-properties-for-repos-get-repository-values'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
