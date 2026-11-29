function New-GitHubSecretScanningBulkCreateRepoCustomPatterns {
<#
    .SYNOPSIS
        Bulk create repository custom patterns

    .DESCRIPTION
        The New-GitHubSecretScanningBulkCreateRepoCustomPatterns cmdlet invokes the POST method of the /repos/{owner}/{repo}/secret-scanning/custom-patterns endpoint (Bulk create repository custom patterns)

        Bulk creates secret scanning custom patterns for a repository.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

        Fine-grained access tokens require the 'administration:write' repository permission.

        Endpoint: POST /repos/{owner}/{repo}/secret-scanning/custom-patterns
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Patterns
        The list of custom patterns to create (maximum 100).

        Required unless -Body is used

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubSecretScanningBulkCreateRepoCustomPatterns -Owner 'octocat' -Repo 'Hello-World' -Patterns @(@{ key = 'value' }) -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/secret-scanning/custom-patterns

    .EXAMPLE
        New-GitHubSecretScanningBulkCreateRepoCustomPatterns -Owner 'octocat' -Repo 'Hello-World' -Body @{ patterns = @(@{ key = 'value' }) }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/bulk-create-repo-custom-patterns
        Category: secret-scanning / custom-patterns

    .LINK
        https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-create-repository-custom-patterns
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/New-GitHubSecretScanningBulkCreateRepoCustomPatterns.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewSecretScanningBulkCreateRepoCustomPatterns')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object[]]$Patterns,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Patterns = 'patterns' }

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
            Path        = '/repos/{owner}/{repo}/secret-scanning/custom-patterns'
            OperationId = 'secret-scanning/bulk-create-repo-custom-patterns'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Bulk create repository custom patterns')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
