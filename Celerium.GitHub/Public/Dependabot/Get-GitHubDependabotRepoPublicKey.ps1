function Get-GitHubDependabotRepoPublicKey {
<#
    .SYNOPSIS
        Get a repository public key

    .DESCRIPTION
        The Get-GitHubDependabotRepoPublicKey cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependabot/secrets/public-key endpoint (Get a repository public key)

        Gets your public key, which you need to encrypt secrets. You need to
        encrypt a secret before you can create or update secrets. Anyone with read access
        to the repository can use this endpoint.

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint if the repository is private.

        Endpoint: GET /repos/{owner}/{repo}/dependabot/secrets/public-key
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
        Get-GitHubDependabotRepoPublicKey -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/dependabot/secrets/public-key

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/get-repo-public-key
        Category: dependabot / secrets

    .LINK
        https://docs.github.com/rest/dependabot/secrets?apiVersion=2026-03-10#get-a-repository-public-key
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepoPublicKey.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHDependabotRepoPublicKey')]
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
            Path        = '/repos/{owner}/{repo}/dependabot/secrets/public-key'
            OperationId = 'dependabot/get-repo-public-key'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
