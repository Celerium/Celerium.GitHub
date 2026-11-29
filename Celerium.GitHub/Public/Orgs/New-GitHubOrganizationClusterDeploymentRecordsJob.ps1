function New-GitHubOrganizationClusterDeploymentRecordsJob {
<#
    .SYNOPSIS
        Create a cluster deployment records job

    .DESCRIPTION
        The New-GitHubOrganizationClusterDeploymentRecordsJob cmdlet invokes the POST method of the /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs endpoint (Create a cluster deployment records job)

        Create a background job to set deployment records for a given cluster.
        Performs validation and permission checks synchronously, returning rejected
        deployments immediately, then enqueues a background job for the actual
        deployment updates. Use the companion GET endpoint to poll for job status.

        Endpoint: POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Cluster
        The cluster name.

        Path parameter [ cluster ]

    .PARAMETER LogicalEnvironment
        The stage of the deployment.

        Required unless -Body is used

        Body property [ logical_environment ]

    .PARAMETER Deployments
        The list of deployments to record.

        Required unless -Body is used

    .PARAMETER PhysicalEnvironment
        The physical region of the deployment.

        Body property [ physical_environment ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubOrganizationClusterDeploymentRecordsJob -Org 'github' -Cluster '<cluster>' -LogicalEnvironment 'prod' -Deployments @(@{ key = 'value' }) -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs

    .EXAMPLE
        New-GitHubOrganizationClusterDeploymentRecordsJob -Org 'github' -Cluster '<cluster>' -Body @{ logical_environment = 'prod' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/create-cluster-deployment-records-job
        Category: orgs / artifact-metadata

    .LINK
        https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#create-a-cluster-deployment-records-job
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationClusterDeploymentRecordsJob.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewOrganizationClusterDeploymentRecordsJob')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Cluster,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$LogicalEnvironment,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object[]]$Deployments,

        [string]$PhysicalEnvironment,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; Cluster = 'cluster' }
        $BodyMap = @{ LogicalEnvironment = 'logical_environment'; Deployments = 'deployments'; PhysicalEnvironment = 'physical_environment' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}/jobs'
            OperationId = 'orgs/create-cluster-deployment-records-job'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a cluster deployment records job')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
