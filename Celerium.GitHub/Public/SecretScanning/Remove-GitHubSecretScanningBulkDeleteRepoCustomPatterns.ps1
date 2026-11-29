function Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns {
<#
    .SYNOPSIS
        Bulk delete repository custom patterns

    .DESCRIPTION
        The Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/secret-scanning/custom-patterns endpoint (Bulk delete repository custom patterns)

        Bulk deletes secret scanning custom patterns for a repository.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint. If this endpoint is only used with public repositories, the token can use the 'public_repo' scope instead.

        Fine-grained access tokens require the 'administration:write' repository permission.

        Endpoint: DELETE /repos/{owner}/{repo}/secret-scanning/custom-patterns
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Patterns
        The list of custom patterns to delete.

        Required unless -Body is used

    .PARAMETER PostDeleteAction
        What to do with alerts associated with the deleted patterns.
        'delete_alerts' permanently removes the alerts.
        'resolve_alerts' resolves the alerts as "pattern deleted".
        Defaults to 'delete_alerts' when not specified.

        Body property [ post_delete_action ]

        Default value: delete_alerts

        Allowed values:
        'delete_alerts', 'resolve_alerts'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns -Owner 'octocat' -Repo 'Hello-World' -Patterns @(@{ key = 'value' }) -Body @{ key = 'value' }

        Invokes DELETE /repos/{owner}/{repo}/secret-scanning/custom-patterns

    .EXAMPLE
        Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns -Owner 'octocat' -Repo 'Hello-World' -Body @{ patterns = @(@{ key = 'value' }) }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/bulk-delete-repo-custom-patterns
        Category: secret-scanning / custom-patterns

    .LINK
        https://docs.github.com/rest/secret-scanning/custom-patterns?apiVersion=2026-03-10#bulk-delete-repository-custom-patterns
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveSecretScanningBulkDeleteRepoCustomPatterns')]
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

        [ValidateSet('delete_alerts', 'resolve_alerts')]
        [string]$PostDeleteAction,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $BodyMap = @{ Patterns = 'patterns'; PostDeleteAction = 'post_delete_action' }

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
            Method      = 'DELETE'
            Path        = '/repos/{owner}/{repo}/secret-scanning/custom-patterns'
            OperationId = 'secret-scanning/bulk-delete-repo-custom-patterns'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Bulk delete repository custom patterns')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
