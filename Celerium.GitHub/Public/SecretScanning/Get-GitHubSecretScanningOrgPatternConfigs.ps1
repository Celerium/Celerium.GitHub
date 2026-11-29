function Get-GitHubSecretScanningOrgPatternConfigs {
<#
    .SYNOPSIS
        List organization pattern configurations

    .DESCRIPTION
        The Get-GitHubSecretScanningOrgPatternConfigs cmdlet invokes the GET method of the /orgs/{org}/secret-scanning/pattern-configurations endpoint (List organization pattern configurations)

        Lists the secret scanning pattern configurations for an organization.

        Personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/secret-scanning/pattern-configurations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecretScanningOrgPatternConfigs -Org 'github'

        Invokes GET /orgs/{org}/secret-scanning/pattern-configurations

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: secret-scanning/list-org-pattern-configs
        Category: secret-scanning / push-protection

    .LINK
        https://docs.github.com/rest/secret-scanning/push-protection?apiVersion=2026-03-10#list-organization-pattern-configurations
        https://celerium.github.io/Celerium.GitHub/site/SecretScanning/Get-GitHubSecretScanningOrgPatternConfigs.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecretScanningOrgPatternConfigs')]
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
            Path        = '/orgs/{org}/secret-scanning/pattern-configurations'
            OperationId = 'secret-scanning/list-org-pattern-configs'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
