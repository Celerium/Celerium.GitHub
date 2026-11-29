function New-GitHubSecretScanningPushProtectionBypass {
<#
    .SYNOPSIS
        Create a push protection bypass

    .DESCRIPTION
        The New-GitHubSecretScanningPushProtectionBypass cmdlet invokes the POST method of the /repos/{owner}/{repo}/secret-scanning/push-protection-bypasses endpoint (Create a push protection bypass)

        Creates a bypass for a previously push protected secret.

        The authenticated user must be the original author of the committed secret.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/secret-scanning/push-protection-bypasses
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Reason
        The reason for bypassing push protection.

        Required unless -Body is used

        Allowed values:
        'false_positive', 'used_in_tests', 'will_fix_later'

    .PARAMETER PlaceholderId
        The ID of the push protection bypass placeholder. This value is returned on any push protected routes.

        Required unless -Body is used

        Body property [ placeholder_id ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubSecretScanningPushProtectionBypass -Owner 'octocat' -Repo 'Hello-World' -Reason 'false_positive' -PlaceholderId '2k4dM4tseyC5lPIsjl5emX9sPNk' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/secret-scanning/push-protection-bypasses

    .EXAMPLE
        New-GitHubSecretScanningPushProtectionBypass -Owner 'octocat' -Repo 'Hello-World' -Body @{ reason = 'false_positive' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/create-push-protection-bypass
        Category: secret-scanning / secret-scanning

    .LINK
        https://docs.github.com/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10#create-a-push-protection-bypass
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/New-GitHubSecretScanningPushProtectionBypass.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewSecretScanningPushProtectionBypass')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('false_positive', 'used_in_tests', 'will_fix_later')]
        [string]$Reason,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$PlaceholderId,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Reason = 'reason'; PlaceholderId = 'placeholder_id' }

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
            Path        = '/repos/{owner}/{repo}/secret-scanning/push-protection-bypasses'
            OperationId = 'secret-scanning/create-push-protection-bypass'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a push protection bypass')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
