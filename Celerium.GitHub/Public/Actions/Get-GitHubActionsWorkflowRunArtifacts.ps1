function Get-GitHubActionsWorkflowRunArtifacts {
<#
    .SYNOPSIS
        List workflow run artifacts

    .DESCRIPTION
        The Get-GitHubActionsWorkflowRunArtifacts cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/runs/{run_id}/artifacts endpoint (List workflow run artifacts)

        Lists artifacts for a workflow run.

        Anyone with read access to the repository can use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

        Endpoint: GET /repos/{owner}/{repo}/actions/runs/{run_id}/artifacts
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER RunId
        The unique identifier of the workflow run.

        Path parameter [ run_id ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER Name
        The name field of an artifact. When specified, only artifacts with this name will be returned.

        Query parameter [ name ]

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubActionsWorkflowRunArtifacts -Owner 'octocat' -Repo 'Hello-World' -RunId 1

        Invokes GET /repos/{owner}/{repo}/actions/runs/{run_id}/artifacts

    .EXAMPLE
        Get-GitHubActionsWorkflowRunArtifacts -Owner 'octocat' -Repo 'Hello-World' -RunId 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/list-workflow-run-artifacts
        Category: actions / artifacts

    .LINK
        https://docs.github.com/rest/actions/artifacts?apiVersion=2026-03-10#list-workflow-run-artifacts
        https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsWorkflowRunArtifacts.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHActionsWorkflowRunArtifacts')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$RunId,

        [long]$PerPage,

        [long]$Page,

        [string]$Name,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; RunId = 'run_id' }
        $QueryMap = @{ PerPage = 'per_page'; Page = 'page'; Name = 'name'; Direction = 'direction' }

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
            Path        = '/repos/{owner}/{repo}/actions/runs/{run_id}/artifacts'
            OperationId = 'actions/list-workflow-run-artifacts'
            PathParameters = $PathValues
            PaginationProperty = 'artifacts'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
