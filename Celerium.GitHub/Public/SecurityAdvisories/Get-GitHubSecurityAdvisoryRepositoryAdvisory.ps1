function Get-GitHubSecurityAdvisoryRepositoryAdvisory {
<#
    .SYNOPSIS
        Get a repository security advisory

    .DESCRIPTION
        The Get-GitHubSecurityAdvisoryRepositoryAdvisory cmdlet invokes the GET method of the /repos/{owner}/{repo}/security-advisories/{ghsa_id} endpoint (Get a repository security advisory)

        Get a repository security advisory using its GitHub Security Advisory (GHSA) identifier.

        Anyone can access any published security advisory on a public repository.

        The authenticated user can access an unpublished security advisory from a repository if they are a security manager or administrator of that repository, or if they are a
        collaborator on the security advisory.

        OAuth app tokens and personal access tokens (classic) need the 'repo' or 'repository_advisories:read' scope to to get a published security advisory in a private repository, or any unpublished security advisory that the authenticated user has access to.

        Endpoint: GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER GhsaId
        The GHSA (GitHub Security Advisory) identifier of the advisory.

        Path parameter [ ghsa_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubSecurityAdvisoryRepositoryAdvisory -Owner 'octocat' -Repo 'Hello-World' -GhsaId '<ghsa_id>'

        Invokes GET /repos/{owner}/{repo}/security-advisories/{ghsa_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/get-repository-advisory
        Category: security-advisories / repository-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#get-a-repository-security-advisory
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/Get-GitHubSecurityAdvisoryRepositoryAdvisory.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHSecurityAdvisoryRepositoryAdvisory')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$GhsaId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; GhsaId = 'ghsa_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/security-advisories/{ghsa_id}'
            OperationId = 'security-advisories/get-repository-advisory'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
