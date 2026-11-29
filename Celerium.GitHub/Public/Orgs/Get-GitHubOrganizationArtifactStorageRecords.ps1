function Get-GitHubOrganizationArtifactStorageRecords {
<#
    .SYNOPSIS
        List artifact storage records

    .DESCRIPTION
        The Get-GitHubOrganizationArtifactStorageRecords cmdlet invokes the GET method of the /orgs/{org}/artifacts/{subject_digest}/metadata/storage-records endpoint (List artifact storage records)

        List artifact storage records with a given subject digest for repositories owned by an organization.

        Results are filtered by the authenticated user's permissions; records for repositories the user cannot read are omitted. Fine-grained access tokens require the 'artifact-metadata:read' permission.

        Endpoint: GET /orgs/{org}/artifacts/{subject_digest}/metadata/storage-records
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SubjectDigest
        The parameter should be set to the attestation's subject's SHA256 digest, in the form 'sha256:HEX_DIGEST'.

        Path parameter [ subject_digest ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationArtifactStorageRecords -Org 'github' -SubjectDigest '<subject_digest>'

        Invokes GET /orgs/{org}/artifacts/{subject_digest}/metadata/storage-records

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-artifact-storage-records
        Category: orgs / artifact-metadata

    .LINK
        https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#list-artifact-storage-records
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationArtifactStorageRecords.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationArtifactStorageRecords')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$SubjectDigest,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SubjectDigest = 'subject_digest' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/artifacts/{subject_digest}/metadata/storage-records'
            OperationId = 'orgs/list-artifact-storage-records'
            PathParameters = $PathValues
            PaginationProperty = 'storage_records'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
