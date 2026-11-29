function New-GitHubDependencyGraphRepositorySnapshot {
<#
    .SYNOPSIS
        Create a snapshot of dependencies for a repository

    .DESCRIPTION
        The New-GitHubDependencyGraphRepositorySnapshot cmdlet invokes the POST method of the /repos/{owner}/{repo}/dependency-graph/snapshots endpoint (Create a snapshot of dependencies for a repository)

        Create a new snapshot of a repository's dependencies.

        The authenticated user must have access to the repository.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/dependency-graph/snapshots
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Version
        The version of the repository snapshot submission.

        Required unless -Body is used

    .PARAMETER Job
        The job value of the request

        Required unless -Body is used

    .PARAMETER Sha
        The commit SHA associated with this dependency snapshot. Maximum length: 64 characters.

        Required unless -Body is used

    .PARAMETER Ref
        The repository branch that triggered this snapshot.

        Required unless -Body is used

    .PARAMETER Detector
        A description of the detector used.

        Required unless -Body is used

    .PARAMETER Scanned
        The time at which the snapshot was scanned.

        Required unless -Body is used

    .PARAMETER Metadata
        User-defined metadata to store domain-specific information limited to 8 keys with scalar values.

    .PARAMETER Manifests
        A collection of package manifests, which are a collection of related dependencies declared in a file or representing a logical group of dependencies.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubDependencyGraphRepositorySnapshot -Owner 'octocat' -Repo 'Hello-World' -Version 0 -Job @{ key = 'value' } -Sha 'ce587453ced02b1526dfb4cb910479d431683101' -Ref 'refs/heads/main' -Detector @{ key = 'value' } -Scanned '<scanned>' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/dependency-graph/snapshots

    .EXAMPLE
        New-GitHubDependencyGraphRepositorySnapshot -Owner 'octocat' -Repo 'Hello-World' -Body @{ version = 0 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependency-graph/create-repository-snapshot
        Category: dependency-graph / dependency-submission

    .LINK
        https://docs.github.com/rest/dependency-graph/dependency-submission?apiVersion=2026-03-10#create-a-snapshot-of-dependencies-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/DependencyGraph/New-GitHubDependencyGraphRepositorySnapshot.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewDependencyGraphRepositorySnapshot')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [long]$Version,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object]$Job,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Sha,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Ref,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object]$Detector,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Scanned,

        [object]$Metadata,

        [object]$Manifests,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Version = 'version'; Job = 'job'; Sha = 'sha'; Ref = 'ref'; Detector = 'detector'; Scanned = 'scanned'; Metadata = 'metadata'; Manifests = 'manifests' }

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
            Path        = '/repos/{owner}/{repo}/dependency-graph/snapshots'
            OperationId = 'dependency-graph/create-repository-snapshot'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a snapshot of dependencies for a repository')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
