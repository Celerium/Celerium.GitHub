function Get-GitHubDependabotAlertsForOrg {
<#
    .SYNOPSIS
        List Dependabot alerts for an organization

    .DESCRIPTION
        The Get-GitHubDependabotAlertsForOrg cmdlet invokes the GET method of the /orgs/{org}/dependabot/alerts endpoint (List Dependabot alerts for an organization)

        Lists Dependabot alerts for an organization.

        The authenticated user must be an owner or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'security_events' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

        Endpoint: GET /orgs/{org}/dependabot/alerts
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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

    .PARAMETER EpssPercentage
        CVE Exploit Prediction Scoring System (EPSS) percentage. Can be specified as:
        - An exact number ('n')
        - Comparators such as '>n', '<n', '>=n', '<=n'
        - A range like 'n..n', where 'n' is a number from 0.0 to 1.0

        Filters the list of alerts based on EPSS percentages. If specified, only alerts with the provided EPSS percentages will be returned.

        Query parameter [ epss_percentage ]

    .PARAMETER ArtifactRegistryUrl
        A comma-separated list of artifact registry URLs. If specified, only alerts for repositories with storage records matching these URLs will be returned.

        Query parameter [ artifact_registry_url ]

    .PARAMETER ArtifactRegistry
        A comma-separated list of Artifact Registry name strings. If specified, only alerts for repositories with storage records matching these registries will be returned.

        Can be: 'jfrog-artifactory'

        Query parameter [ artifact_registry ]

    .PARAMETER Has
        Filters the list of alerts based on whether the alert has the given value. If specified, only alerts meeting this criterion will be returned.
        Multiple 'has' filters can be passed to filter for alerts that have all of the values.

        Query parameter [ has ]

    .PARAMETER Assignee
        Filter alerts by assignees.
        Provide a comma-separated list of user handles (e.g., 'octocat' or 'octocat,hubot') to return alerts assigned to any of the specified users.
        Use '*' to list alerts with at least one assignee or 'none' to list alerts with no assignees.

        Query parameter [ assignee ]

    .PARAMETER RuntimeRisk
        A comma-separated list of runtime risk strings. If specified, only alerts for repositories with deployment records matching these risks will be returned.

        Can be: 'critical-resource', 'internet-exposed', 'sensitive-data', 'lateral-movement'

        Query parameter [ runtime_risk ]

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
        Get-GitHubDependabotAlertsForOrg -Org 'github'

        Invokes GET /orgs/{org}/dependabot/alerts

    .EXAMPLE
        Get-GitHubDependabotAlertsForOrg -Org 'github' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/list-alerts-for-org
        Category: dependabot / alerts

    .LINK
        https://docs.github.com/rest/dependabot/alerts?apiVersion=2026-03-10#list-dependabot-alerts-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotAlertsForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependabotAlertsForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Classification,

        [string]$State,

        [string]$Severity,

        [string]$Ecosystem,

        [string]$Package,

        [string]$EpssPercentage,

        [string]$ArtifactRegistryUrl,

        [string]$ArtifactRegistry,

        [object]$Has,

        [string]$Assignee,

        [string]$RuntimeRisk,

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

        $PathMap = @{ Org = 'org' }
        $QueryMap = @{ Classification = 'classification'; State = 'state'; Severity = 'severity'; Ecosystem = 'ecosystem'; Package = 'package'; EpssPercentage = 'epss_percentage'; ArtifactRegistryUrl = 'artifact_registry_url'; ArtifactRegistry = 'artifact_registry'; Has = 'has'; Assignee = 'assignee'; RuntimeRisk = 'runtime_risk'; Scope = 'scope'; Relationship = 'relationship'; Sort = 'sort'; Direction = 'direction'; Before = 'before'; After = 'after'; PerPage = 'per_page' }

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
            Path        = '/orgs/{org}/dependabot/alerts'
            OperationId = 'dependabot/list-alerts-for-org'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
