function Get-GitHubCodespaceCheckPermissionsForDevcontainer {
<#
    .SYNOPSIS
        Check if permissions defined by a devcontainer have been accepted by the authenticated user

    .DESCRIPTION
        The Get-GitHubCodespaceCheckPermissionsForDevcontainer cmdlet invokes the GET method of the /repos/{owner}/{repo}/codespaces/permissions_check endpoint (Check if permissions defined by a devcontainer have been accepted by the authenticated user)

        Checks whether the permissions defined by a given devcontainer configuration have been accepted by the authenticated user.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: GET /repos/{owner}/{repo}/codespaces/permissions_check
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Ref
        The git reference that points to the location of the devcontainer configuration to use for the permission check. The value of 'ref' will typically be a branch name ('heads/BRANCH_NAME'). For more information, see "Git References (https://git-scm.com/book/en/v2/Git-Internals-Git-References)" in the Git documentation.

        Query parameter [ ref ]

    .PARAMETER DevcontainerPath
        Path to the devcontainer.json configuration to use for the permission check.

        Query parameter [ devcontainer_path ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCodespaceCheckPermissionsForDevcontainer -Owner 'octocat' -Repo 'Hello-World' -Ref 'master' -DevcontainerPath '.devcontainer/example/devcontainer.json'

        Invokes GET /repos/{owner}/{repo}/codespaces/permissions_check

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/check-permissions-for-devcontainer
        Category: codespaces / codespaces

    .LINK
        https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#check-if-permissions-defined-by-a-devcontainer-have-been-accepted-by-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Get-GitHubCodespaceCheckPermissionsForDevcontainer.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCodespaceCheckPermissionsForDevcontainer')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Ref,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$DevcontainerPath,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo' }
        $QueryMap = @{ Ref = 'ref'; DevcontainerPath = 'devcontainer_path' }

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
            Path        = '/repos/{owner}/{repo}/codespaces/permissions_check'
            OperationId = 'codespaces/check-permissions-for-devcontainer'
            PathParameters = $PathValues
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
