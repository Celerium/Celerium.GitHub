function Get-GitHubCodeScanningAlertsForRepo {
<#
    .SYNOPSIS
        List code scanning alerts for a repository

    .DESCRIPTION
        The Get-GitHubCodeScanningAlertsForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/code-scanning/alerts endpoint (List code scanning alerts for a repository)

        Lists code scanning alerts.

        The response includes a 'most_recent_instance' object.
        This provides details of the most recent instance of this alert
        for the default branch (or for the specified Git reference if you used 'ref' in the request).

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

        Endpoint: GET /repos/{owner}/{repo}/code-scanning/alerts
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

    .PARAMETER Ref
        The Git reference for the results you want to list. The 'ref' for a branch can be formatted either as 'refs/heads/<branch name>' or simply '<branch name>'. To reference a pull request use 'refs/pull/<number>/merge'.

        Query parameter [ ref ]

    .PARAMETER Pr
        The number of the pull request for the results you want to list.

        Query parameter [ pr ]

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results before this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results after this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ after ]

    .PARAMETER Sort
        The property by which to sort the results.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated'

    .PARAMETER State
        If specified, only code scanning alerts with this state will be returned.

        Query parameter [ state ]

        Allowed values:
        'open', 'closed', 'dismissed', 'fixed'

    .PARAMETER Severity
        If specified, only code scanning alerts with this severity will be returned.

        Query parameter [ severity ]

        Allowed values:
        'critical', 'high', 'medium', 'low', 'warning', 'note', 'error'

    .PARAMETER Assignees
        Filter alerts by assignees. Provide a comma-separated list of user handles (e.g., 'octocat' or 'octocat,hubot').
        Use '*' to list alerts with at least one assignee or 'none' to list alerts with no assignees.

        Query parameter [ assignees ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeScanningAlertsForRepo -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/code-scanning/alerts

    .EXAMPLE
        Get-GitHubCodeScanningAlertsForRepo -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/list-alerts-for-repo
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-code-scanning-alerts-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningAlertsForRepo.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeScanningAlertsForRepo')]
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

        [string]$Ref,

        [long]$Pr,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [string]$Before,

        [string]$After,

        [ValidateSet('created', 'updated')]
        [string]$Sort,

        [ValidateSet('open', 'closed', 'dismissed', 'fixed')]
        [string]$State,

        [ValidateSet('critical', 'high', 'medium', 'low', 'warning', 'note', 'error')]
        [string]$Severity,

        [string]$Assignees,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ ToolName = 'tool_name'; ToolGuid = 'tool_guid'; Page = 'page'; PerPage = 'per_page'; Ref = 'ref'; Pr = 'pr'; Direction = 'direction'; Before = 'before'; After = 'after'; Sort = 'sort'; State = 'state'; Severity = 'severity'; Assignees = 'assignees' }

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
            Path        = '/repos/{owner}/{repo}/code-scanning/alerts'
            OperationId = 'code-scanning/list-alerts-for-repo'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
