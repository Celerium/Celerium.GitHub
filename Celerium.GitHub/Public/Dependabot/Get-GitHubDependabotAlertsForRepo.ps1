function Get-GitHubDependabotAlertsForRepo {
<#
    .SYNOPSIS
        List Dependabot alerts for a repository

    .DESCRIPTION
        The Get-GitHubDependabotAlertsForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependabot/alerts endpoint (List Dependabot alerts for a repository)

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

        Endpoint: GET /repos/{owner}/{repo}/dependabot/alerts
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Classification
        A comma-separated list of vulnerability classifications. If specified, only alerts for vulnerabilities with these classifications will be returned.

        Can be: 'malware', 'general'

        Query parameter [ classification ]

    .PARAMETER State
        A comma-separated list of states. If specified, only alerts with these states will be returned.

        Can be: 'auto_dismissed', 'dismissed', 'fixed', 'open'

        Query parameter [ state ]

    .PARAMETER Severity
        A comma-separated list of severities. If specified, only alerts with these severities will be returned.

        Can be: 'low', 'medium', 'high', 'critical'

        Query parameter [ severity ]

    .PARAMETER Ecosystem
        A comma-separated list of ecosystems. If specified, only alerts for these ecosystems will be returned.

        Can be: 'composer', 'go', 'maven', 'npm', 'nuget', 'pip', 'pub', 'rubygems', 'rust'

        Query parameter [ ecosystem ]

    .PARAMETER Package
        A comma-separated list of package names. If specified, only alerts for these packages will be returned.

        Query parameter [ package ]

    .PARAMETER Manifest
        A comma-separated list of full manifest paths. If specified, only alerts for these manifests will be returned.

        Query parameter [ manifest ]

    .PARAMETER EpssPercentage
        CVE Exploit Prediction Scoring System (EPSS) percentage. Can be specified as:
        - An exact number ('n')
        - Comparators such as '>n', '<n', '>=n', '<=n'
        - A range like 'n..n', where 'n' is a number from 0.0 to 1.0

        Filters the list of alerts based on EPSS percentages. If specified, only alerts with the provided EPSS percentages will be returned.

        Query parameter [ epss_percentage ]

    .PARAMETER Has
        Filters the list of alerts based on whether the alert has the given value. If specified, only alerts meeting this criterion will be returned.
        Multiple 'has' filters can be passed to filter for alerts that have all of the values. Currently, only 'patch' is supported.

        Query parameter [ has ]

    .PARAMETER Assignee
        Filter alerts by assignees.
        Provide a comma-separated list of user handles (e.g., 'octocat' or 'octocat,hubot') to return alerts assigned to any of the specified users.
        Use '*' to list alerts with at least one assignee or 'none' to list alerts with no assignees.

        Query parameter [ assignee ]

    .PARAMETER Scope
        The scope of the vulnerable dependency. If specified, only alerts with this scope will be returned.

        Query parameter [ scope ]

        Allowed values:
        'development', 'runtime'

    .PARAMETER Relationship
        A comma-separated list of relationships of the vulnerable dependency to your project. If specified, only alerts with these relationships will be returned.
        [!NOTE]
        We are rolling out support for dependency relationship across ecosystems. This value will be "unknown" for all dependencies in unsupported ecosystems.

        Query parameter [ relationship ]

    .PARAMETER Sort
        The property by which to sort the results.
        'created' means when the alert was created.
        'updated' means when the alert's state last changed.
        'epss_percentage' sorts alerts by the Exploit Prediction Scoring System (EPSS) percentage.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated', 'epss_percentage'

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

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubDependabotAlertsForRepo -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/dependabot/alerts

    .EXAMPLE
        Get-GitHubDependabotAlertsForRepo -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/list-alerts-for-repo
        Category: dependabot / alerts

    .LINK
        https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#list-dependabot-alerts-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotAlertsForRepo.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependabotAlertsForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Classification,

        [string]$State,

        [string]$Severity,

        [string]$Ecosystem,

        [string]$Package,

        [string]$Manifest,

        [string]$EpssPercentage,

        [object]$Has,

        [string]$Assignee,

        [ValidateSet('development', 'runtime')]
        [string]$Scope,

        [string]$Relationship,

        [ValidateSet('created', 'updated', 'epss_percentage')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [string]$Before,

        [string]$After,

        [long]$PerPage,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Classification = 'classification'; State = 'state'; Severity = 'severity'; Ecosystem = 'ecosystem'; Package = 'package'; Manifest = 'manifest'; EpssPercentage = 'epss_percentage'; Has = 'has'; Assignee = 'assignee'; Scope = 'scope'; Relationship = 'relationship'; Sort = 'sort'; Direction = 'direction'; Before = 'before'; After = 'after'; PerPage = 'per_page' }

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
            Path        = '/repos/{owner}/{repo}/dependabot/alerts'
            OperationId = 'dependabot/list-alerts-for-repo'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
