function Get-GitHubRepositoryCollaboratorPermissionLevel {
<#
    .SYNOPSIS
        Get repository permissions for a user

    .DESCRIPTION
        The Get-GitHubRepositoryCollaboratorPermissionLevel cmdlet invokes the GET method of the /repos/{owner}/{repo}/collaborators/{username}/permission endpoint (Get repository permissions for a user)

        Checks the repository permission and role of a collaborator.

        The 'permission' attribute provides the legacy base roles of 'admin', 'write', 'read', and 'none', where the
        'maintain' role is mapped to 'write' and the 'triage' role is mapped to 'read'.
        The 'role_name' attribute provides the name of the assigned role, including custom roles. The
        'permission' can also be used to determine which base level of access the collaborator has to the repository.

        The calculated permissions are the highest role assigned to the collaborator after considering all sources of grants, including: repo, teams, organization, and enterprise.
        There is presently not a way to differentiate between an organization level grant and a repository level grant from this endpoint response.

        Endpoint: GET /repos/{owner}/{repo}/collaborators/{username}/permission
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryCollaboratorPermissionLevel -Owner 'octocat' -Repo 'Hello-World' -Username 'octocat'

        Invokes GET /repos/{owner}/{repo}/collaborators/{username}/permission

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-collaborator-permission-level
        Category: collaborators / collaborators

    .LINK
        https://docs.github.com/rest/collaborators/collaborators?apiVersion=2026-03-10#get-repository-permissions-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/Collaborators/Get-GitHubRepositoryCollaboratorPermissionLevel.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCollaboratorPermissionLevel')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; Username = 'username' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/collaborators/{username}/permission'
            OperationId = 'repos/get-collaborator-permission-level'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
