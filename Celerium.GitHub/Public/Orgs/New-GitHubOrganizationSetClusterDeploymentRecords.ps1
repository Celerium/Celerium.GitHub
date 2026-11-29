function New-GitHubOrganizationSetClusterDeploymentRecords {
<#
    .SYNOPSIS
        Set cluster deployment records

    .DESCRIPTION
        The New-GitHubOrganizationSetClusterDeploymentRecords cmdlet invokes the POST method of the /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster} endpoint (Set cluster deployment records)

        Set deployment records for a given cluster.
        If proposed records in the 'deployments' field have identical 'cluster', 'logical_environment',
        'physical_environment', and 'deployment_name' values as existing records, the existing records will be updated.
        If no existing records match, new records will be created.
        Note: Artifacts are uniquely identified by the combination of their repository and digest fields. If two entries in the deployments
        array resolve to the same repository and have identical digest fields but differing name and version fields, the endpoint will use
        the artifact name and version from the record processed first, since a single artifact (identified by repository and digest) can
        only have one name and version.

        Endpoint: POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}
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

    .PARAMETER PartialSuccess
        When enabled, deployments associated with repositories the actor can write to are processed
        while deployments associated with repositories that cannot be resolved or written to by the actor
        are skipped and reported in the 'errors' array. When false (the default), the endpoint returns
        an error if any targeted repository cannot be resolved, the actor lacks write access, or no matching attestation can be found.

        Body property [ partial_success ]

    .PARAMETER ReturnRecords
        If true, the endpoint will return the set records in the response body

        Body property [ return_records ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubOrganizationSetClusterDeploymentRecords -Org 'github' -Cluster '<cluster>' -LogicalEnvironment 'prod' -Deployments @(@{ key = 'value' }) -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}

    .EXAMPLE
        New-GitHubOrganizationSetClusterDeploymentRecords -Org 'github' -Cluster '<cluster>' -Body @{ logical_environment = 'prod' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/set-cluster-deployment-records
        Category: orgs / artifact-metadata

    .LINK
        https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#set-cluster-deployment-records
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationSetClusterDeploymentRecords.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewOrganizationSetClusterDeploymentRecords')]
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

        [switch]$PartialSuccess,

        [switch]$ReturnRecords,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; Cluster = 'cluster' }
        $BodyMap = @{ LogicalEnvironment = 'logical_environment'; Deployments = 'deployments'; PhysicalEnvironment = 'physical_environment'; PartialSuccess = 'partial_success'; ReturnRecords = 'return_records' }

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
            Path        = '/orgs/{org}/artifacts/metadata/deployment-record/cluster/{cluster}'
            OperationId = 'orgs/set-cluster-deployment-records'
            PathParameters = $PathValues
            PaginationProperty = 'deployment_records'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Set cluster deployment records')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
