function Get-GitHubSecretScanningAlertsForRepo {
<#
    .SYNOPSIS
        List secret scanning alerts for a repository

    .DESCRIPTION
        The Get-GitHubSecretScanningAlertsForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/secret-scanning/alerts endpoint (List secret scanning alerts for a repository)

        Lists secret scanning alerts for an eligible repository, from newest to oldest.

        The authenticated user must be an administrator for the repository or for the organization that owns the repository to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'security_events' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

        Endpoint: GET /repos/{owner}/{repo}/secret-scanning/alerts
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER State
        Set to 'open' or 'resolved' to only list secret scanning alerts in a specific state.

        Query parameter [ state ]

        Allowed values:
        'open', 'resolved'

    .PARAMETER SecretType
        A comma-separated list of secret types to return. All default secret patterns are returned. To return generic patterns, pass the token name(s) in the parameter. See "Supported secret scanning patterns (https://docs.github.com/code-security/secret-scanning/introduction/supported-secret-scanning-patterns#supported-secrets)" for a complete list of secret types.

        Query parameter [ secret_type ]

    .PARAMETER ExcludeSecretTypes
        A comma-separated list of secret types to exclude from the results. All default secret patterns are returned except those matching the specified types. Cannot be combined with the 'secret_type' parameter. See "Supported secret scanning patterns (https://docs.github.com/code-security/secret-scanning/introduction/supported-secret-scanning-patterns#supported-secrets)" for a complete list of secret types.

        Query parameter [ exclude_secret_types ]

    .PARAMETER ExcludeProviders
        A comma-separated list of provider slugs to exclude from the results.
        Provider slugs use lowercase with underscores (e.g., 'github_secret_scanning', 'clojars').
        You can find the provider slug in the 'provider_slug' field of each alert.
        Cannot be combined with the 'providers' parameter.

        Query parameter [ exclude_providers ]

    .PARAMETER Providers
        A comma-separated list of provider slugs to filter by.
        Provider slugs use lowercase with underscores (e.g., 'github_secret_scanning', 'clojars').
        You can find the provider slug in the 'provider_slug' field of each alert.
        Cannot be combined with the 'exclude_providers' parameter.

        Query parameter [ providers ]

    .PARAMETER Resolution
        A comma-separated list of resolutions. Only secret scanning alerts with one of these resolutions are listed. Valid resolutions are 'false_positive', 'wont_fix', 'revoked', 'pattern_edited', 'pattern_deleted' or 'used_in_tests'.

        Query parameter [ resolution ]

    .PARAMETER Assignee
        Filters alerts by assignee. Use '*' to get all assigned alerts, 'none' to get all unassigned alerts, or a GitHub username to get alerts assigned to a specific user.

        Query parameter [ assignee ]

    .PARAMETER Sort
        The property to sort the results by. 'created' means when the alert was created. 'updated' means when the alert was updated or resolved.

        Query parameter [ sort ]

        Default value: created

        Allowed values:
        'created', 'updated'

    .PARAMETER Direction
        The direction to sort the results by.

        Query parameter [ direction ]

        Default value: desc

        Allowed values:
        'asc', 'desc'

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for events before this cursor. To receive an initial cursor on your first request, include an empty "before" query string.

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for events after this cursor. To receive an initial cursor on your first request, include an empty "after" query string.

        Query parameter [ after ]

    .PARAMETER Validity
        A comma-separated list of validities that, when present, will return alerts that match the validities in this list. Valid options are 'active', 'inactive', and 'unknown'.

        Query parameter [ validity ]

    .PARAMETER IsPubliclyLeaked
        A boolean value representing whether or not to filter alerts by the publicly-leaked tag being present.

        Query parameter [ is_publicly_leaked ]

    .PARAMETER IsMultiRepo
        A boolean value representing whether or not to filter alerts by the multi-repo tag being present.

        Query parameter [ is_multi_repo ]

    .PARAMETER HideSecret
        A boolean value representing whether or not to hide literal secrets in the results.

        Query parameter [ hide_secret ]

    .PARAMETER IsBypassed
        A boolean value ('true' or 'false') indicating whether to filter alerts by their push protection bypass status. When set to 'true', only alerts that were created because a push protection rule was bypassed will be returned. When set to 'false', only alerts that were not caused by a push protection bypass will be returned.

        Query parameter [ is_bypassed ]

    .PARAMETER IncludedMetadata
        A comma-separated list of metadata fields to filter alerts by. Only alerts that have all of the
        specified metadata fields attached will be returned. Possible values are: 'owner-email', 'owner-id',
        'owner-name', 'secret-id', 'secret-name', 'secret-issued-date', 'secret-expiration-date', 'organization-name',
        'organization-id', 'last-used-date', and 'has-organization-access'.

        Query parameter [ included_metadata ]

    .PARAMETER OwnerEmailHash
        Filters alerts to only those whose attached 'owner_email' metadata field matches the
        provided value. The value must be the lowercase hex-encoded SHA-256 hash of the email
        address to match (for example, the SHA-256 of 'user@example.com'). Only alerts that
        have an 'owner_email' metadata value whose SHA-256 hash equals this parameter are
        returned.

        Query parameter [ owner_email_hash ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecretScanningAlertsForRepo -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/secret-scanning/alerts

    .EXAMPLE
        Get-GitHubSecretScanningAlertsForRepo -Owner 'octocat' -Repo 'Hello-World' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/list-alerts-for-repo
        Category: secret-scanning / secret-scanning

    .LINK
        https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#list-secret-scanning-alerts-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningAlertsForRepo.html
#>

    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'SecretType')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'ExcludeSecretTypes')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'HideSecret')]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingPlainTextForPassword', 'IsBypassed')]
    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecretScanningAlertsForRepo')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [ValidateSet('open', 'resolved')]
        [string]$State,

        [string]$SecretType,

        [string]$ExcludeSecretTypes,

        [string]$ExcludeProviders,

        [string]$Providers,

        [string]$Resolution,

        [string]$Assignee,

        [ValidateSet('created', 'updated')]
        [string]$Sort,

        [ValidateSet('asc', 'desc')]
        [string]$Direction,

        [long]$Page,

        [long]$PerPage,

        [string]$Before,

        [string]$After,

        [string]$Validity,

        [switch]$IsPubliclyLeaked,

        [switch]$IsMultiRepo,

        [switch]$HideSecret,

        [switch]$IsBypassed,

        [string]$IncludedMetadata,

        [string]$OwnerEmailHash,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ State = 'state'; SecretType = 'secret_type'; ExcludeSecretTypes = 'exclude_secret_types'; ExcludeProviders = 'exclude_providers'; Providers = 'providers'; Resolution = 'resolution'; Assignee = 'assignee'; Sort = 'sort'; Direction = 'direction'; Page = 'page'; PerPage = 'per_page'; Before = 'before'; After = 'after'; Validity = 'validity'; IsPubliclyLeaked = 'is_publicly_leaked'; IsMultiRepo = 'is_multi_repo'; HideSecret = 'hide_secret'; IsBypassed = 'is_bypassed'; IncludedMetadata = 'included_metadata'; OwnerEmailHash = 'owner_email_hash' }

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
            Path        = '/repos/{owner}/{repo}/secret-scanning/alerts'
            OperationId = 'secret-scanning/list-alerts-for-repo'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
