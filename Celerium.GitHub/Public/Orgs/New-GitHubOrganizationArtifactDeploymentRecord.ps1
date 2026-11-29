function New-GitHubOrganizationArtifactDeploymentRecord {
<#
    .SYNOPSIS
        Create an artifact deployment record

    .DESCRIPTION
        The New-GitHubOrganizationArtifactDeploymentRecord cmdlet invokes the POST method of the /orgs/{org}/artifacts/metadata/deployment-record endpoint (Create an artifact deployment record)

        Create or update deployment records for an artifact associated
        with an organization.
        This endpoint allows you to record information about a specific
        artifact, such as its name, digest, environments, cluster, and
        deployment.
        The deployment name has to be unique within a cluster (i.e a
        combination of logical, physical environment and cluster) as it
        identifies unique deployment.
        Multiple requests for the same combination of logical, physical
        environment, cluster and deployment name will only create one
        record, successive request will update the existing record.
        This allows for a stable tracking of a deployment where the actual
        deployed artifact can change over time.

        Endpoint: POST /orgs/{org}/artifacts/metadata/deployment-record
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the artifact.

        Required unless -Body is used

    .PARAMETER Digest
        The hex encoded digest of the artifact.

        Required unless -Body is used

    .PARAMETER Status
        The status of the artifact. Can be either deployed or decommissioned.

        Required unless -Body is used

        Allowed values:
        'deployed', 'decommissioned'

    .PARAMETER LogicalEnvironment
        The stage of the deployment.

        Required unless -Body is used

        Body property [ logical_environment ]

    .PARAMETER DeploymentName
        The unique identifier for the deployment represented by the new record. To accommodate differing
        containers and namespaces within a cluster, the following format is recommended:
        {namespaceName}-{deploymentName}-{containerName}.

        Required unless -Body is used

        Body property [ deployment_name ]

    .PARAMETER Version
        The artifact version.

    .PARAMETER PhysicalEnvironment
        The physical region of the deployment.

        Body property [ physical_environment ]

    .PARAMETER Cluster
        The deployment cluster.

    .PARAMETER Tags
        The tags associated with the deployment.

    .PARAMETER RuntimeRisks
        A list of runtime risks associated with the deployment.

        Body property [ runtime_risks ]

        Allowed values:
        'critical-resource', 'internet-exposed', 'lateral-movement', 'sensitive-data'

    .PARAMETER GithubRepository
        The name of the GitHub repository associated with the artifact. This should be used
        when there are no provenance attestations available for the artifact. The repository
        must belong to the organization specified in the path parameter.

        If a provenance attestation is available for the artifact, the API will use
        the repository information from the attestation instead of this parameter.

        Body property [ github_repository ]

    .PARAMETER ReturnRecords
        If true, the endpoint will return the created or updated record in the response body.

        Body property [ return_records ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubOrganizationArtifactDeploymentRecord -Org 'github' -Name 'awesome-image' -Digest '<digest>' -Status 'deployed' -LogicalEnvironment 'prod' -DeploymentName 'deployment-pod' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/artifacts/metadata/deployment-record

    .EXAMPLE
        New-GitHubOrganizationArtifactDeploymentRecord -Org 'github' -Body @{ name = 'awesome-image' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/create-artifact-deployment-record
        Category: orgs / artifact-metadata

    .LINK
        https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#create-an-artifact-deployment-record
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationArtifactDeploymentRecord.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewOrganizationArtifactDeploymentRecord')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Digest,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('deployed', 'decommissioned')]
        [string]$Status,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$LogicalEnvironment,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$DeploymentName,

        [string]$Version,

        [string]$PhysicalEnvironment,

        [string]$Cluster,

        [object]$Tags,

        [ValidateSet('critical-resource', 'internet-exposed', 'lateral-movement', 'sensitive-data')]
        [string[]]$RuntimeRisks,

        [string]$GithubRepository,

        [switch]$ReturnRecords,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Name = 'name'; Digest = 'digest'; Status = 'status'; LogicalEnvironment = 'logical_environment'; DeploymentName = 'deployment_name'; Version = 'version'; PhysicalEnvironment = 'physical_environment'; Cluster = 'cluster'; Tags = 'tags'; RuntimeRisks = 'runtime_risks'; GithubRepository = 'github_repository'; ReturnRecords = 'return_records' }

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
            Path        = '/orgs/{org}/artifacts/metadata/deployment-record'
            OperationId = 'orgs/create-artifact-deployment-record'
            PathParameters = $PathValues
            PaginationProperty = 'deployment_records'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create an artifact deployment record')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
