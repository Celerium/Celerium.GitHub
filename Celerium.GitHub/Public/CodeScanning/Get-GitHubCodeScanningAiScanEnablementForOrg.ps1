function Get-GitHubCodeScanningAiScanEnablementForOrg {
<#
    .SYNOPSIS
        Get the AI Scan setting for an organization

    .DESCRIPTION
        The Get-GitHubCodeScanningAiScanEnablementForOrg cmdlet invokes the GET method of the /orgs/{org}/code-scanning/ai-scan endpoint (Get the AI Scan setting for an organization)

        Gets the AI Scan setting stored on an organization.

        The response reports the value stored on the organization. Organization respects enterprise policy.

        The authenticated user must be an owner or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org', 'repo', or 'write:org' scope to use this endpoint. Organization owners can use 'admin:org' or 'repo'; security managers need 'write:org'.

        Endpoint: GET /orgs/{org}/code-scanning/ai-scan
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeScanningAiScanEnablementForOrg -Org 'github'

        Invokes GET /orgs/{org}/code-scanning/ai-scan

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-scanning/get-ai-scan-enablement-for-org
        Category: code-scanning / code-scanning

    .LINK
        https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-ai-scan-setting-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/CodeScanning/Get-GitHubCodeScanningAiScanEnablementForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeScanningAiScanEnablementForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/code-scanning/ai-scan'
            OperationId = 'code-scanning/get-ai-scan-enablement-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
