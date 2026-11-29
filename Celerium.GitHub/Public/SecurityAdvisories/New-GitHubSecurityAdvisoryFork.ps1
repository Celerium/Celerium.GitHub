function New-GitHubSecurityAdvisoryFork {
<#
    .SYNOPSIS
        Create a temporary private fork

    .DESCRIPTION
        The New-GitHubSecurityAdvisoryFork cmdlet invokes the POST method of the /repos/{owner}/{repo}/security-advisories/{ghsa_id}/forks endpoint (Create a temporary private fork)

        Create a temporary private fork to collaborate on fixing a security vulnerability in a repository.

        Repository administrators, organization owners, and security managers can create a temporary private fork. The original reporter of a privately reported vulnerability can also create one while they remain a collaborator on the security advisory.
        [!NOTE]
        Forking a repository happens asynchronously. You may have to wait up to 5 minutes before you can access the fork.

        Endpoint: POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/forks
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
        New-GitHubSecurityAdvisoryFork -Owner 'octocat' -Repo 'Hello-World' -GhsaId '<ghsa_id>'

        Invokes POST /repos/{owner}/{repo}/security-advisories/{ghsa_id}/forks

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: security-advisories/create-fork
        Category: security-advisories / repository-advisories

    .LINK
        https://docs.github.com/rest/security-advisories/repository-advisories?apiVersion=2026-03-10#create-a-temporary-private-fork
        https://celerium.github.io/Celerium.GitHub/site/SecurityAdvisories/New-GitHubSecurityAdvisoryFork.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewSecurityAdvisoryFork')]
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
            Method      = 'POST'
            Path        = '/repos/{owner}/{repo}/security-advisories/{ghsa_id}/forks'
            OperationId = 'security-advisories/create-fork'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a temporary private fork')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
