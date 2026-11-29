function Get-GitHubOrganizationAttestations {
<#
    .SYNOPSIS
        List attestations

    .DESCRIPTION
        The Get-GitHubOrganizationAttestations cmdlet invokes the GET method of the /orgs/{org}/attestations/{subject_digest} endpoint (List attestations)

        List a collection of artifact attestations with a given subject digest that are associated with repositories owned by an organization.

        The collection of attestations returned by this endpoint is filtered according to the authenticated user's permissions; if the authenticated user cannot read a repository, the attestations associated with that repository will not be included in the response. In addition, when using a fine-grained access token the 'attestations:read' permission is required.

        Please note: in order to offer meaningful security benefits, an attestation's signature and timestamps must be cryptographically verified, and the identity of the attestation signer must be validated. Attestations can be verified using the GitHub CLI 'attestation verify' command (https://cli.github.com/manual/gh_attestation_verify). For more information, see our guide on how to use artifact attestations to establish a build's provenance (https://docs.github.com/actions/security-guides/using-artifact-attestations-to-establish-provenance-for-builds).

        Endpoint: GET /orgs/{org}/attestations/{subject_digest}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SubjectDigest
        The parameter should be set to the attestation's subject's SHA256 digest, in the form 'sha256:HEX_DIGEST'.

        Path parameter [ subject_digest ]

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Before
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results before this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ before ]

    .PARAMETER After
        A cursor, as given in the Link header (https://docs.github.com/rest/guides/using-pagination-in-the-rest-api#using-link-headers). If specified, the query only searches for results after this cursor. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ after ]

    .PARAMETER PredicateType
        Optional filter for fetching attestations with a given predicate type.
        This option accepts 'provenance', 'sbom', 'release', or freeform text
        for custom predicate types.

        Query parameter [ predicate_type ]

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationAttestations -Org 'github' -SubjectDigest '<subject_digest>'

        Invokes GET /orgs/{org}/attestations/{subject_digest}

    .EXAMPLE
        Get-GitHubOrganizationAttestations -Org 'github' -SubjectDigest '<subject_digest>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-attestations
        Category: orgs / attestations

    .LINK
        https://docs.github.com/rest/orgs/attestations?apiVersion=2026-03-10#list-attestations
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationAttestations.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationAttestations')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SubjectDigest,

        [long]$PerPage,

        [string]$Before,

        [string]$After,

        [string]$PredicateType,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SubjectDigest = 'subject_digest' }
        $QueryMap = @{ PerPage = 'per_page'; Before = 'before'; After = 'after'; PredicateType = 'predicate_type' }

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
            Path        = '/orgs/{org}/attestations/{subject_digest}'
            OperationId = 'orgs/list-attestations'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
