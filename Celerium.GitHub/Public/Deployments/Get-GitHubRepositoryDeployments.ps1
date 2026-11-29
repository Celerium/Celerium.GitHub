function Get-GitHubRepositoryDeployments {
<#
    .SYNOPSIS
        List deployments

    .DESCRIPTION
        The Get-GitHubRepositoryDeployments cmdlet invokes the GET method of the /repos/{owner}/{repo}/deployments endpoint (List deployments)

        Simple filtering of deployments is available via query parameters:

        Endpoint: GET /repos/{owner}/{repo}/deployments
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Sha
        The SHA recorded at creation time.

        Query parameter [ sha ]

        Default value: none

    .PARAMETER Ref
        The name of the ref. This can be a branch, tag, or SHA.

        Query parameter [ ref ]

        Default value: none

    .PARAMETER Task
        The name of the task for the deployment (e.g., 'deploy' or 'deploy:migrations').

        Query parameter [ task ]

        Default value: none

    .PARAMETER Environment
        The name of the environment that was deployed to (e.g., 'staging' or 'production').

        Query parameter [ environment ]

        Default value: none

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryDeployments -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/deployments

    .EXAMPLE
        Get-GitHubRepositoryDeployments -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-deployments
        Category: deployments / deployments

    .LINK
        https://docs.github.com/rest/deployments/deployments?apiVersion=2026-03-10#list-deployments
        https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryDeployments.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryDeployments')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Sha,

        [string]$Ref,

        [string]$Task,

        [string]$Environment,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Sha = 'sha'; Ref = 'ref'; Task = 'task'; Environment = 'environment'; PerPage = 'per_page'; Page = 'page' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/deployments'
            OperationId = 'repos/list-deployments'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
