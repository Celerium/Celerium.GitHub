function Get-GitHubPrivateRegistryOrgPublicKey {
<#
    .SYNOPSIS
        Get private registries public key for an organization

    .DESCRIPTION
        The Get-GitHubPrivateRegistryOrgPublicKey cmdlet invokes the GET method of the /orgs/{org}/private-registries/public-key endpoint (Get private registries public key for an organization)

        Gets the org public key, which is needed to encrypt private registry secrets. You need to encrypt a secret before you can create or update secrets.

        OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: GET /orgs/{org}/private-registries/public-key
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubPrivateRegistryOrgPublicKey -Org 'github'

        Invokes GET /orgs/{org}/private-registries/public-key

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: private-registries/get-org-public-key
        Category: private-registries / organization-configurations

    .LINK
        https://docs.github.com/rest/private-registries/organization-configurations?apiVersion=2026-03-10#get-private-registries-public-key-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/PrivateRegistries/Get-GitHubPrivateRegistryOrgPublicKey.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHPrivateRegistryOrgPublicKey')]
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
            Path        = '/orgs/{org}/private-registries/public-key'
            OperationId = 'private-registries/get-org-public-key'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
