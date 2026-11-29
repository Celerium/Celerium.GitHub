function Get-GitHubCopilotSpaceCollaboratorsForUser {
<#
    .SYNOPSIS
        List collaborators for a Copilot Space for a user

    .DESCRIPTION
        The Get-GitHubCopilotSpaceCollaboratorsForUser cmdlet invokes the GET method of the /users/{username}/copilot-spaces/{space_number}/collaborators endpoint (List collaborators for a Copilot Space for a user)

        Lists all collaborators for a specific Copilot Space owned by a user. The authenticated user must be the owner of the space or have admin access to the space.

        Each collaborator entry specifies which user has access to the space and at what level (reader, writer, or admin). The space owner is excluded from this list.

        Team collaborators are not supported for user-owned Copilot Spaces.

        OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

        Endpoint: GET /users/{username}/copilot-spaces/{space_number}/collaborators
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER SpaceNumber
        The unique identifier of the Copilot Space.

        Path parameter [ space_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotSpaceCollaboratorsForUser -Username 'octocat' -SpaceNumber 1

        Invokes GET /users/{username}/copilot-spaces/{space_number}/collaborators

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/list-collaborators-for-user
        Category: copilot-spaces / collaborators
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#list-collaborators-for-a-copilot-space-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceCollaboratorsForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotSpaceCollaboratorsForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; SpaceNumber = 'space_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/users/{username}/copilot-spaces/{space_number}/collaborators'
            OperationId = 'copilot-spaces/list-collaborators-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
