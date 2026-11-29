function Get-GitHubAgentOrgPublicKey {
<#
    .SYNOPSIS
        Get an organization public key

    .DESCRIPTION
        The Get-GitHubAgentOrgPublicKey cmdlet invokes the GET method of the /orgs/{org}/agents/secrets/public-key endpoint (Get an organization public key)

        Gets your public key, which you need to encrypt secrets. You need to
        encrypt a secret before you can create or update secrets.

        Authenticated users must have collaborator access to a repository to create, update, or read secrets.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint. If the repository is private, the 'repo' scope is also required.

        Endpoint: GET /orgs/{org}/agents/secrets/public-key
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAgentOrgPublicKey -Org 'github'

        Invokes GET /orgs/{org}/agents/secrets/public-key

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: agents/get-org-public-key
        Category: agents / secrets

    .LINK
        https://docs.github.com/rest/agents/secrets?apiVersion=2026-03-10#get-an-organization-public-key
        https://celerium.github.io/Celerium.GitHub/site/Agents/Get-GitHubAgentOrgPublicKey.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAgentOrgPublicKey')]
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
            Path        = '/orgs/{org}/agents/secrets/public-key'
            OperationId = 'agents/get-org-public-key'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
