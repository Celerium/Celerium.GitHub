function Get-GitHubRepositoryCombinedStatusForRef {
<#
    .SYNOPSIS
        Get the combined status for a specific reference

    .DESCRIPTION
        The Get-GitHubRepositoryCombinedStatusForRef cmdlet invokes the GET method of the /repos/{owner}/{repo}/commits/{ref}/status endpoint (Get the combined status for a specific reference)

        Users with pull access in a repository can access a combined view of commit statuses for a given ref. The ref can be a SHA, a branch name, or a tag name.

        Additionally, a combined 'state' is returned. The 'state' is one of:

        - failure if any of the contexts report as 'error' or 'failure'
        - pending if there are no statuses or a context is 'pending'
        - success if the latest status for all contexts is 'success'

        Endpoint: GET /repos/{owner}/{repo}/commits/{ref}/status
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Ref
        The commit reference. Can be a commit SHA, branch name ('heads/BRANCH_NAME'), or tag name ('tags/TAG_NAME'). For more information, see "Git References (https://git-scm.com/book/en/v2/Git-Internals-Git-References)" in the Git documentation.

        Path parameter [ ref ]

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
        Get-GitHubRepositoryCombinedStatusForRef -Owner 'octocat' -Repo 'Hello-World' -Ref '<ref>'

        Invokes GET /repos/{owner}/{repo}/commits/{ref}/status

    .EXAMPLE
        Get-GitHubRepositoryCombinedStatusForRef -Owner 'octocat' -Repo 'Hello-World' -Ref '<ref>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-combined-status-for-ref
        Category: commits / statuses

    .LINK
        https://docs.github.com/rest/commits/statuses?apiVersion=2026-03-10#get-the-combined-status-for-a-specific-reference
        https://celerium.github.io/Celerium.GitHub/site/Commits/Get-GitHubRepositoryCombinedStatusForRef.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCombinedStatusForRef')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Ref,

        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Ref = 'ref' }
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
            Path        = '/repos/{owner}/{repo}/commits/{ref}/status'
            OperationId = 'repos/get-combined-status-for-ref'
            PathParameters = $PathValues
            PaginationProperty = 'statuses'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
