function Remove-GitHubCopilotSpaceCollaboratorForOrg {
<#
    .SYNOPSIS
        Remove a collaborator from an organization Copilot Space

    .DESCRIPTION
        The Remove-GitHubCopilotSpaceCollaboratorForOrg cmdlet invokes the DELETE method of the /orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier} endpoint (Remove a collaborator from an organization Copilot Space)

        Removes a collaborator from a specific Copilot Space owned by an organization. The authenticated user must have appropriate permissions to manage collaborators.

        OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

        Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space. They must also have been granted access to every repository referenced by resources in the space.

        Endpoint: DELETE /orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SpaceNumber
        The unique identifier of the Copilot Space.

        Path parameter [ space_number ]

    .PARAMETER ActorType
        The type of actor (user or team).

        Path parameter [ actor_type ]

        Allowed values:
        'User', 'Team'

    .PARAMETER ActorIdentifier
        The username (for users) or team slug (for teams). The numeric ID of a user or team is also accepted.

        Path parameter [ actor_identifier ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubCopilotSpaceCollaboratorForOrg -Org 'github' -SpaceNumber 1 -ActorType 'User' -ActorIdentifier '<actor_identifier>'

        Invokes DELETE /orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/remove-collaborator-for-org
        Category: copilot-spaces / collaborators

    .LINK
        https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#remove-a-collaborator-from-an-organization-copilot-space
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Remove-GitHubCopilotSpaceCollaboratorForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCopilotSpaceCollaboratorForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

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

        $PathMap = @{ Org = 'org'; SpaceNumber = 'space_number'; ActorType = 'actor_type'; ActorIdentifier = 'actor_identifier' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}'
            OperationId = 'copilot-spaces/remove-collaborator-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove a collaborator from an organization Copilot Space')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
