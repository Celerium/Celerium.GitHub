function Get-GitHubCodespaceRepoMachinesForAuthenticatedUser {
<#
    .SYNOPSIS
        List available machine types for a repository

    .DESCRIPTION
        The Get-GitHubCodespaceRepoMachinesForAuthenticatedUser cmdlet invokes the GET method of the /repos/{owner}/{repo}/codespaces/machines endpoint (List available machine types for a repository)

        List the machine types available for a given repository based on its configuration.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/codespaces/machines
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Location
        The location to check for available machines. Assigned by IP if not provided.

        Query parameter [ location ]

    .PARAMETER ClientIp
        IP for location auto-detection when proxying a request

        Query parameter [ client_ip ]

    .PARAMETER Ref
        The branch or commit to check for prebuild availability and devcontainer restrictions.

        Query parameter [ ref ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodespaceRepoMachinesForAuthenticatedUser -Owner 'octocat' -Repo 'Hello-World'

        Invokes GET /repos/{owner}/{repo}/codespaces/machines

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/repo-machines-for-authenticated-user
        Category: codespaces / machines

    .LINK
        https://docs.github.com/rest/codespaces/machines?apiVersion=2026-03-10#list-available-machine-types-for-a-repository
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceRepoMachinesForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodespaceRepoMachinesForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [string]$Location,

        [string]$ClientIp,

        [string]$Ref,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Location = 'location'; ClientIp = 'client_ip'; Ref = 'ref' }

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
            Path        = '/repos/{owner}/{repo}/codespaces/machines'
            OperationId = 'codespaces/repo-machines-for-authenticated-user'
            PathParameters = $PathValues
            PaginationProperty = 'machines'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
