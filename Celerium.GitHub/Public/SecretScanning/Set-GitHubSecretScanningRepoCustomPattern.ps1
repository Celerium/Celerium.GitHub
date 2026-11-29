function Set-GitHubSecretScanningRepoCustomPattern {
<#
    .SYNOPSIS
        Update a repository custom pattern

    .DESCRIPTION
        The Set-GitHubSecretScanningRepoCustomPattern cmdlet invokes the PATCH method of the /repos/{owner}/{repo}/secret-scanning/custom-patterns/{pattern_id} endpoint (Update a repository custom pattern)

        Updates a secret scanning custom pattern for a repository.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

        Fine-grained access tokens require the 'administration:write' repository permission.

        Endpoint: PATCH /repos/{owner}/{repo}/secret-scanning/custom-patterns/{pattern_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER PatternId
        The ID of the custom pattern.

        Path parameter [ pattern_id ]

    .PARAMETER Pattern
        The updated regular expression of the custom pattern.

    .PARAMETER StartDelimiter
        The updated start delimiter regex for the custom pattern.

        Body property [ start_delimiter ]

    .PARAMETER EndDelimiter
        The updated end delimiter regex for the custom pattern.

        Body property [ end_delimiter ]

    .PARAMETER MustMatch
        Updated list of regexes that the secret must match.

        Body property [ must_match ]

    .PARAMETER MustNotMatch
        Updated list of regexes that the secret must not match.

        Body property [ must_not_match ]

    .PARAMETER CustomPatternVersion
        The version of the entity. This is used to confirm you're updating the current version of the entity and mitigate unintentionally overriding someone else's update.

        Body property [ custom_pattern_version ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubSecretScanningRepoCustomPattern -Owner 'octocat' -Repo 'Hello-World' -PatternId 1

        Invokes PATCH /repos/{owner}/{repo}/secret-scanning/custom-patterns/{pattern_id}

    .EXAMPLE
        Set-GitHubSecretScanningRepoCustomPattern -Owner 'octocat' -Repo 'Hello-World' -PatternId 1 -Body @{ pattern = 'updated_secret_[0-9A-Z]{16}' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/update-repo-custom-pattern
        Category: secret-scanning / custom-patterns

    .LINK
        https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#update-a-repository-custom-pattern
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Set-GitHubSecretScanningRepoCustomPattern.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetSecretScanningRepoCustomPattern')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$PatternId,

        [string]$Pattern,

        [string]$StartDelimiter,

        [string]$EndDelimiter,

        [string[]]$MustMatch,

        [string[]]$MustNotMatch,

        [string]$CustomPatternVersion,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; PatternId = 'pattern_id' }
        $BodyMap = @{ Pattern = 'pattern'; StartDelimiter = 'start_delimiter'; EndDelimiter = 'end_delimiter'; MustMatch = 'must_match'; MustNotMatch = 'must_not_match'; CustomPatternVersion = 'custom_pattern_version' }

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
            elseif ($null -ne $RequestBody) { throw 'The -Body value must be a hashtable or object when it is combined with other body parameters' }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'PATCH'
            Path        = '/repos/{owner}/{repo}/secret-scanning/custom-patterns/{pattern_id}'
            OperationId = 'secret-scanning/update-repo-custom-pattern'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update a repository custom pattern')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
