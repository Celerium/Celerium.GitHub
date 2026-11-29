function Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser {
<#
    .SYNOPSIS
        List devcontainer configurations in a repository for the authenticated user

    .DESCRIPTION
        The Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser cmdlet invokes the GET method of the /repos/{owner}/{repo}/codespaces/devcontainers endpoint (List devcontainer configurations in a repository for the authenticated user)

        Lists the devcontainer.json files associated with a specified repository and the authenticated user. These files
        specify launchpoint configurations for codespaces created within the repository.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/codespaces/devcontainers
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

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
        Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/codespaces/devcontainers

    .EXAMPLE
        Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/list-devcontainers-in-repository-for-authenticated-user
        Category: codespaces / codespaces

    .LINK
        https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#list-devcontainer-configurations-in-a-repository-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodespaceDevcontainersInRepositoryForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/repos/{owner}/{repo}/codespaces/devcontainers'
            OperationId = 'codespaces/list-devcontainers-in-repository-for-authenticated-user'
            PathParameters = $PathValues
            PaginationProperty = 'devcontainers'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
