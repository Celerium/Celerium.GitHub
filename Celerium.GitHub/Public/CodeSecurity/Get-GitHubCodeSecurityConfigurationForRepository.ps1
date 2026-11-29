function Get-GitHubCodeSecurityConfigurationForRepository {
<#
    .SYNOPSIS
        Get the code security configuration associated with a repository

    .DESCRIPTION
        The Get-GitHubCodeSecurityConfigurationForRepository cmdlet invokes the GET method of the /repos/{owner}/{repo}/code-security-configuration endpoint (Get the code security configuration associated with a repository)

        Get the code security configuration that manages a repository's code security settings.

        The authenticated user must be an administrator or security manager for the organization to use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/code-security-configuration
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodeSecurityConfigurationForRepository -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/code-security-configuration

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: code-security/get-configuration-for-repository
        Category: code-security / configurations

    .LINK
        https://docs.github.com/rest/code-security/configurations?apiVersion=2026-03-10#get-the-code-security-configuration-associated-with-a-repository
        https://celerium.github.io/Celerium.GitHub/site/CodeSecurity/Get-GitHubCodeSecurityConfigurationForRepository.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodeSecurityConfigurationForRepository')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/code-security-configuration'
            OperationId = 'code-security/get-configuration-for-repository'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
