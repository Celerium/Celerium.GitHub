function Get-GitHubOrganizationArtifactDeploymentRecords {
<#
    .SYNOPSIS
        List artifact deployment records

    .DESCRIPTION
        The Get-GitHubOrganizationArtifactDeploymentRecords cmdlet invokes the GET method of the /orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records endpoint (List artifact deployment records)

        List deployment records for an artifact metadata associated with an organization.

        Endpoint: GET /orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SubjectDigest
        The SHA256 digest of the artifact, in the form 'sha256:HEX_DIGEST'.

        Path parameter [ subject_digest ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationArtifactDeploymentRecords -Org 'github' -SubjectDigest '<subject_digest>'

        Invokes GET /orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/list-artifact-deployment-records
        Category: orgs / artifact-metadata

    .LINK
        https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#list-artifact-deployment-records
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationArtifactDeploymentRecords.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationArtifactDeploymentRecords')]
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
            Path        = '/orgs/{org}/artifacts/{subject_digest}/metadata/deployment-records'
            OperationId = 'orgs/list-artifact-deployment-records'
            PathParameters = $PathValues
            PaginationProperty = 'deployment_records'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
