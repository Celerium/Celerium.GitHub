function New-GitHubOrganizationArtifactStorageRecord {
<#
    .SYNOPSIS
        Create artifact metadata storage record

    .DESCRIPTION
        The New-GitHubOrganizationArtifactStorageRecord cmdlet invokes the POST method of the /orgs/{org}/artifacts/metadata/storage-record endpoint (Create artifact metadata storage record)

        Create metadata storage records for artifacts associated with an organization.
        This endpoint will create a new artifact storage record on behalf of any artifact matching the provided digest and
        associated with a repository owned by the organization.

        Endpoint: POST /orgs/{org}/artifacts/metadata/storage-record
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Name
        The name of the artifact.

        Required unless -Body is used

    .PARAMETER Digest
        The digest of the artifact (algorithm:hex-encoded-digest).

        Required unless -Body is used

    .PARAMETER RegistryUrl
        The base URL of the artifact registry.

        Required unless -Body is used

        Body property [ registry_url ]

    .PARAMETER Version
        The artifact version.

    .PARAMETER ArtifactUrl
        The URL where the artifact is stored.

        Body property [ artifact_url ]

    .PARAMETER Path
        The path of the artifact.

    .PARAMETER Repository
        The repository name within the registry.

    .PARAMETER Status
        The status of the artifact (e.g., active, inactive).

        Default value: active

        Allowed values:
        'active', 'eol', 'deleted'

    .PARAMETER GithubRepository
        The name of the GitHub repository associated with the artifact. This should be used
        when there are no provenance attestations available for the artifact. The repository
        must belong to the organization specified in the path parameter.

        If a provenance attestation is available for the artifact, the API will use
        the repository information from the attestation instead of this parameter.

        Body property [ github_repository ]

    .PARAMETER ReturnRecords
        If true, the endpoint will return the created record in the response body.

        Body property [ return_records ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubOrganizationArtifactStorageRecord -Org 'github' -Name 'libfoo' -Digest '<digest>' -RegistryUrl 'https://reg.example.com/artifactory/' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/artifacts/metadata/storage-record

    .EXAMPLE
        New-GitHubOrganizationArtifactStorageRecord -Org 'github' -Body @{ name = 'libfoo' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/create-artifact-storage-record
        Category: orgs / artifact-metadata

    .LINK
        https://docs.github.com/rest/orgs/artifact-metadata?apiVersion=2026-03-10#create-artifact-metadata-storage-record
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationArtifactStorageRecord.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewOrganizationArtifactStorageRecord')]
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
        [ValidateNotNullOrEmpty()]
        [string]$RegistryUrl,

        [string]$Version,

        [string]$ArtifactUrl,

        [string]$Path,

        [string]$Repository,

        [ValidateSet('active', 'eol', 'deleted')]
        [string]$Status,

        [string]$GithubRepository,

        [switch]$ReturnRecords,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Name = 'name'; Digest = 'digest'; RegistryUrl = 'registry_url'; Version = 'version'; ArtifactUrl = 'artifact_url'; Path = 'path'; Repository = 'repository'; Status = 'status'; GithubRepository = 'github_repository'; ReturnRecords = 'return_records' }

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
            Path        = '/orgs/{org}/artifacts/metadata/storage-record'
            OperationId = 'orgs/create-artifact-storage-record'
            PathParameters = $PathValues
            PaginationProperty = 'storage_records'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create artifact metadata storage record')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
