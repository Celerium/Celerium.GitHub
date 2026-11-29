function Get-GitHubCodeScanningRecentAnalyses {
<#
    .SYNOPSIS
        List code scanning analyses for a repository

    .DESCRIPTION
        The Get-GitHubCodeScanningRecentAnalyses cmdlet invokes the GET method of the /repos/{owner}/{repo}/code-scanning/analyses endpoint (List code scanning analyses for a repository)

        Lists the details of all code scanning analyses for a repository,
        starting with the most recent.
        The response is paginated and you can use the 'page' and 'per_page' parameters
        to list the analyses you're interested in.
        By default 30 analyses are listed per page.

        The 'rules_count' field in the response give the number of rules
        that were run in the analysis.
        For very old analyses this data is not available,
        and '0' is returned in this field.
        [!WARNING]
        Closing down notice: The 'tool_name' field is closing down and will, in future, not be included in the response for this endpoint. The example response reflects this change. The tool name can now be found inside the 'tool' field.

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

        Endpoint: GET /repos/{owner}/{repo}/code-scanning/analyses
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER ToolName
        The name of a code scanning tool. Only results by this tool will be listed. You can specify the tool by using either 'tool_name' or 'tool_guid', but not both.

        Query parameter [ tool_name ]

    .PARAMETER ToolGuid
        The GUID of a code scanning tool. Only results by this tool will be listed. Note that some code scanning tools may not include a GUID in their analysis data. You can specify the tool by using either 'tool_guid' or 'tool_name', but not both.

        Query parameter [ tool_guid ]

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Pr
        The number of the pull request for the results you want to list.

        Query parameter [ pr ]

    .PARAMETER Ref
        The Git reference for the analyses you want to list. The 'ref' for a branch can be formatted either as 'refs/heads/<branch name>' or simply '<branch name>'. To reference a pull request use 'refs/pull/<number>/merge'.

        Query parameter [ ref ]

    .PARAMETER SarifId
        Filter analyses belonging to the same SARIF upload.

        Query parameter [ sarif_id ]

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER Sort
        The property by which to sort the results.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created'

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeScanningRecentAnalyses -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/code-scanning/analyses

    .EXAMPLE
        Get-GitHubCodeScanningRecentAnalyses -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/list-recent-analyses
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-code-scanning-analyses-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningRecentAnalyses.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeScanningRecentAnalyses')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$ToolName,

        [string]$ToolGuid,

        [long]$Page,

        [long]$PerPage,

        [long]$Pr,

        [string]$Ref,

        [string]$SarifId,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [ValidateSet('created')]
        [string]$Sort,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ ToolName = 'tool_name'; ToolGuid = 'tool_guid'; Page = 'page'; PerPage = 'per_page'; Pr = 'pr'; Ref = 'ref'; SarifId = 'sarif_id'; Direction = 'direction'; Sort = 'sort' }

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
            Path        = '/repos/{owner}/{repo}/code-scanning/analyses'
            OperationId = 'code-scanning/list-recent-analyses'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
