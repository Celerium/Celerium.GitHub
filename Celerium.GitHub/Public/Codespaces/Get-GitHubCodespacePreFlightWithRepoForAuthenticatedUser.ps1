function Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser {
<#
    .SYNOPSIS
        Get default attributes for a codespace

    .DESCRIPTION
        The Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser cmdlet invokes the GET method of the /repos/{owner}/{repo}/codespaces/new endpoint (Get default attributes for a codespace)

        Gets the default attributes for codespaces created by the user with the repository.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/codespaces/new
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Ref
        The branch or commit to check for a default devcontainer path. If not specified, the default branch will be checked.

        Query parameter [ ref ]

    .PARAMETER ClientIp
        An alternative IP for default location auto-detection, such as when proxying a request.

        Query parameter [ client_ip ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/codespaces/new

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/pre-flight-with-repo-for-authenticated-user
        Category: codespaces / codespaces

    .LINK
        https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#get-default-attributes-for-a-codespace
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodespacePreFlightWithRepoForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Ref,

        [string]$ClientIp,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Ref = 'ref'; ClientIp = 'client_ip' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/codespaces/new'
            OperationId = 'codespaces/pre-flight-with-repo-for-authenticated-user'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
