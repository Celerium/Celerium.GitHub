function Remove-GitHubCopilotSpaceForUser {
<#
    .SYNOPSIS
        Delete a Copilot Space for a user

    .DESCRIPTION
        The Remove-GitHubCopilotSpaceForUser cmdlet invokes the DELETE method of the /users/{username}/copilot-spaces/{space_number} endpoint (Delete a Copilot Space for a user)

        Deletes a Copilot Space owned by a user. The authenticated user must be the owner of the space.

        Warning: This action is permanent and cannot be undone. Deleting a space will remove all associated resources and configurations.

        OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

        Endpoint: DELETE /users/{username}/copilot-spaces/{space_number}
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
        Remove-GitHubCopilotSpaceForUser -Username 'octocat' -SpaceNumber 1

        Invokes DELETE /users/{username}/copilot-spaces/{space_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/delete-for-user
        Category: copilot-spaces / copilot-spaces
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#delete-a-copilot-space-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Remove-GitHubCopilotSpaceForUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCopilotSpaceForUser')]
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
            Method      = 'DELETE'
            Path        = '/users/{username}/copilot-spaces/{space_number}'
            OperationId = 'copilot-spaces/delete-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a Copilot Space for a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
