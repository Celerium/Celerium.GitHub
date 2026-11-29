function Set-GitHubCodeScanningAiScanEnablementForOrg {
<#
    .SYNOPSIS
        Update the AI Scan setting for an organization

    .DESCRIPTION
        The Set-GitHubCodeScanningAiScanEnablementForOrg cmdlet invokes the PATCH method of the /orgs/{org}/code-scanning/ai-scan endpoint (Update the AI Scan setting for an organization)

        Updates the AI Scan setting stored on an organization.

        The organization respects the enterprise policy, so enabling is rejected when the enterprise disallows AI Scan.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org', 'repo', or 'write:org' scope to use this endpoint. Organization owners can use 'admin:org' or 'repo'; security managers need 'write:org'.

        Endpoint: PATCH /orgs/{org}/code-scanning/ai-scan
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PrScan
        Whether AI Scan on pull requests is enabled for the organization. Organization respects enterprise policy. Disabled organizations prevent repositories from enabling AI Scan. Enabled organizations enable AI Scan for their repositories, but individual repositories can opt out.

        Body property [ pr_scan ]

        Allowed values:
        'enabled', 'disabled'

    .PARAMETER RepositoryScan
        Whether the full repository AI Scan is enabled for the organization. Organization respects enterprise policy. Disabled organizations prevent repositories from enabling the full repository AI Scan. Enabled organizations enable it for their repositories, but individual repositories can opt out.

        Body property [ repository_scan ]

        Allowed values:
        'enabled', 'disabled'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCodeScanningAiScanEnablementForOrg -Org 'github'

        Invokes PATCH /orgs/{org}/code-scanning/ai-scan

    .EXAMPLE
        Set-GitHubCodeScanningAiScanEnablementForOrg -Org 'github' -Body @{ pr_scan = 'enabled' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/update-ai-scan-enablement-for-org
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-the-ai-scan-setting-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Set-GitHubCodeScanningAiScanEnablementForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodeScanningAiScanEnablementForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [ValidateSet('enabled', 'disabled')]
        [string]$PrScan,

        [ValidateSet('enabled', 'disabled')]
        [string]$RepositoryScan,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ PrScan = 'pr_scan'; RepositoryScan = 'repository_scan' }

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
            Path        = '/orgs/{org}/code-scanning/ai-scan'
            OperationId = 'code-scanning/update-ai-scan-enablement-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update the AI Scan setting for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
