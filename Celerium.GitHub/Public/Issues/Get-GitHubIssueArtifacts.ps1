function Get-GitHubIssueArtifacts {
<#
    .SYNOPSIS
        List issue artifacts

    .DESCRIPTION
        The Get-GitHubIssueArtifacts cmdlet invokes the GET method of the /repos/{owner}/{repo}/issues/{issue_number}/artifacts endpoint (List issue artifacts)

        Lists artifacts attached to an issue. Results are ordered by artifact number.

        The 'type' parameter filters the response to artifacts of one type.
        Results can be requested by page. The page defaults to '1'; the page size
        defaults to '30' and can be set from '1' to '100'.

        The response is a bare array and does not include pagination metadata such as
        a 'Link' header, a total count, or the service's 'has_next_page' signal.

        Endpoint: GET /repos/{owner}/{repo}/issues/{issue_number}/artifacts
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

    .PARAMETER Type
        The artifact type to return.

        Query parameter [ type ]

        Allowed values:
        'generic', 'link', 'plan', 'embedded_html'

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
        Get-GitHubIssueArtifacts -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1

        Invokes GET /repos/{owner}/{repo}/issues/{issue_number}/artifacts

    .EXAMPLE
        Get-GitHubIssueArtifacts -Owner 'octocat' -Repo 'Hello-World' -IssueNumber 1 -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: issues/list-issue-artifacts
        Category: issues / artifacts

    .LINK
        https://docs.github.com/rest/issues/artifacts?apiVersion=2026-03-10#list-issue-artifacts
        https://celerium.github.io/Celerium.GitHub/site/Issues/Get-GitHubIssueArtifacts.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHIssueArtifacts')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$IssueNumber,

        [ValidateSet('generic', 'link', 'plan', 'embedded_html')]
        [string]$Type,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; IssueNumber = 'issue_number' }
        $QueryMap = @{ Type = 'type'; PerPage = 'per_page'; Page = 'page' }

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
            Path        = '/repos/{owner}/{repo}/issues/{issue_number}/artifacts'
            OperationId = 'issues/list-issue-artifacts'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
