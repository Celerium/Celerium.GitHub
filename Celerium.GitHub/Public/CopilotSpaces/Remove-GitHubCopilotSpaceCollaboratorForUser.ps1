function Remove-GitHubCopilotSpaceCollaboratorForUser {
<#
    .SYNOPSIS
        Remove a collaborator from a Copilot Space for a user

    .DESCRIPTION
        The Remove-GitHubCopilotSpaceCollaboratorForUser cmdlet invokes the DELETE method of the /users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier} endpoint (Remove a collaborator from a Copilot Space for a user)

        Removes a collaborator from a specific Copilot Space owned by a user. The authenticated user must be the owner of the space or have admin access to the space.

        OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

        Endpoint: DELETE /users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER SpaceNumber
        The unique identifier of the Copilot Space.

        Path parameter [ space_number ]

    .PARAMETER ActorType
        The type of actor (must be 'User' for user-owned spaces; 'Team' will be rejected).

        Path parameter [ actor_type ]

        Allowed values:
        'User', 'Team'

    .PARAMETER ActorIdentifier
        The username of the collaborator. The numeric user ID is also accepted.

        Path parameter [ actor_identifier ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubCopilotSpaceCollaboratorForUser -Username 'octocat' -SpaceNumber 1 -ActorType 'User' -ActorIdentifier '<actor_identifier>'

        Invokes DELETE /users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/remove-collaborator-for-user
        Category: copilot-spaces / collaborators
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#remove-a-collaborator-from-a-copilot-space-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Remove-GitHubCopilotSpaceCollaboratorForUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCopilotSpaceCollaboratorForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateSet('User', 'Team')]
        [string]$ActorType,

        [Parameter(Mandatory, Position = 3, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$ActorIdentifier,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; SpaceNumber = 'space_number'; ActorType = 'actor_type'; ActorIdentifier = 'actor_identifier' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}'
            OperationId = 'copilot-spaces/remove-collaborator-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove a collaborator from a Copilot Space for a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
