function Remove-GitHubCopilotSpaceResourceForUser {
<#
    .SYNOPSIS
        Delete a resource from a Copilot Space for a user

    .DESCRIPTION
        The Remove-GitHubCopilotSpaceResourceForUser cmdlet invokes the DELETE method of the /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id} endpoint (Delete a resource from a Copilot Space for a user)

        Deletes a resource from a specific Copilot Space owned by a user.
        The authenticated user must have write permissions on the space.

        OAuth app tokens and personal access tokens (classic) need the 'write:user' scope to use this endpoint.

        Endpoint: DELETE /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}
        API version: 2026-03-10

    .PARAMETER Username
        The handle for the GitHub user account.

        Path parameter [ username ]

    .PARAMETER SpaceNumber
        The unique identifier of the Copilot Space.

        Path parameter [ space_number ]

    .PARAMETER SpaceResourceId
        The unique identifier of the resource.

        Path parameter [ space_resource_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubCopilotSpaceResourceForUser -Username 'octocat' -SpaceNumber 1 -SpaceResourceId 1

        Invokes DELETE /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/delete-resource-for-user
        Category: copilot-spaces / resources
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#delete-a-resource-from-a-copilot-space-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Remove-GitHubCopilotSpaceResourceForUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCopilotSpaceResourceForUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$SpaceResourceId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Username = 'username'; SpaceNumber = 'space_number'; SpaceResourceId = 'space_resource_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}'
            OperationId = 'copilot-spaces/delete-resource-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a resource from a Copilot Space for a user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
