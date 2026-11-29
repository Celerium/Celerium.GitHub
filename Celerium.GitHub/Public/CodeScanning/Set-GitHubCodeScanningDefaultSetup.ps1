function Set-GitHubCodeScanningDefaultSetup {
<#
    .SYNOPSIS
        Update a code scanning default setup configuration

    .DESCRIPTION
        The Set-GitHubCodeScanningDefaultSetup cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/code-scanning/default-setup endpoint (Update a code scanning default setup configuration)

        Updates a code scanning default setup configuration.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with private or public repositories, or the 'public_repo' scope to use this endpoint with only public repositories.

        Endpoint: PATCH /repos/{owner}/{repo}/code-scanning/default-setup
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER State
        The desired state of code scanning default setup.

        Allowed values:
        'configured', 'not-configured'

    .PARAMETER RunnerType
        Runner type to be used.

        Body property [ runner_type ]

        Allowed values:
        'standard', 'labeled'

    .PARAMETER RunnerLabel
        Runner label to be used if the runner type is labeled.

        Body property [ runner_label ]

    .PARAMETER QuerySuite
        CodeQL query suite to be used.

        Body property [ query_suite ]

        Allowed values:
        'default', 'extended'

    .PARAMETER ThreatModel
        Threat model to be used for code scanning analysis. Use 'remote' to analyze only network sources and 'remote_and_local' to include local sources like filesystem access, command-line arguments, database reads, environment variable and standard input.

        Body property [ threat_model ]

        Allowed values:
        'remote', 'remote_and_local'

    .PARAMETER Languages
        CodeQL languages to be analyzed.

        Allowed values:
        'actions', 'c-cpp', 'csharp', 'go', 'java-kotlin', 'javascript-typescript', 'python', 'ruby', 'swift'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCodeScanningDefaultSetup -Owner 'octocat' -Repo 'Hello-World'

        Invokes PATCH /repos/{owner}/{repo}/code-scanning/default-setup

    .EXAMPLE
        Set-GitHubCodeScanningDefaultSetup -Owner 'octocat' -Repo 'Hello-World' -Body @{ state = 'configured' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/update-default-setup
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-a-code-scanning-default-setup-configuration
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Set-GitHubCodeScanningDefaultSetup.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodeScanningDefaultSetup')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [ValidateSet('configured', 'not-configured')]
        [string]$State,

        [ValidateSet('standard', 'labeled')]
        [string]$RunnerType,

        [string]$RunnerLabel,

        [ValidateSet('default', 'extended')]
        [string]$QuerySuite,

        [ValidateSet('remote', 'remote_and_local')]
        [string]$ThreatModel,

        [ValidateSet('actions', 'c-cpp', 'csharp', 'go', 'java-kotlin', 'javascript-typescript', 'python', 'ruby', 'swift')]
        [string[]]$Languages,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ State = 'state'; RunnerType = 'runner_type'; RunnerLabel = 'runner_label'; QuerySuite = 'query_suite'; ThreatModel = 'threat_model'; Languages = 'languages' }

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
            Method      = 'PATCH'
            Path        = '/repos/{owner}/{repo}/code-scanning/default-setup'
            OperationId = 'code-scanning/update-default-setup'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a code scanning default setup configuration')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
