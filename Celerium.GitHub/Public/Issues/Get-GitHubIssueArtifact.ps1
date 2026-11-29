function Get-GitHubIssueArtifact {
<#
    .SYNOPSIS
        Get an issue artifact

    .DESCRIPTION
        The Get-GitHubIssueArtifact cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number} endpoint (Get an issue artifact)

        Returns an artifact attached to an issue by its per-issue artifact number,
        along with its version history ordered from newest to oldest.

        Endpoint: GET /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER IssueNumber
        The number that identifies the issue.

        Path parameter [ issue_number ]

    .PARAMETER ArtifactNumber
        The artifact number within the issue.

        Path parameter [ artifact_number ]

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
        Get-GitHubIssueArtifact -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -ArtifactNumber 1

        Invokes GET /repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}

    .EXAMPLE
        Get-GitHubIssueArtifact -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -ArtifactNumber 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/get-issue-artifact
        Category: issues / artifacts

    .LINK
        https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#get-an-issue-artifact
        https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueArtifact.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHIssueArtifact')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [long]$ArtifactNumber,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number'; ArtifactNumber = 'artifact_number' }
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
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}'
            OperationId = 'issues/get-issue-artifact'
            PathParameters = $PathValues
            PaginationProperty = 'versions'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
