function Get-GitHubOrganizationClusterDeploymentRecordsJob {
<#
    .SYNOPSIS
        Get cluster deployment records job status

    .DESCRIPTION
        The Get-GitHubOrganizationClusterDeploymentRecordsJob cmdlet invokes the GET method of the /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{job_id} endpoint (Get cluster deployment records job status)

        Get the status and results of a previously created cluster deployment records job.

        Endpoint: GET /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{job_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Cluster
        The cluster name.

        Path parameter [ cluster ]

    .PARAMETER JobId
        The ID of the job.

        Path parameter [ job_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubOrganizationClusterDeploymentRecordsJob -Org 'github' -Cluster '<cluster>' -JobId 1

        Invokes GET /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{job_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/get-cluster-deployment-records-job
        Category: orgs / artifact-metadata

    .LINK
        https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#get-cluster-deployment-records-job-status
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Get-GitHubOrganizationClusterDeploymentRecordsJob.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHOrganizationClusterDeploymentRecordsJob')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Cluster,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$JobId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; Cluster = 'cluster'; JobId = 'job_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs/{job_id}'
            OperationId = 'orgs/get-cluster-deployment-records-job'
            PathParameters = $PathValues
            PaginationProperty = 'errors'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
