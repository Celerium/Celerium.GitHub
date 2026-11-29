function Get-GitHubCopilotSpaceResourceForUser {
<#
    .SYNOPSIS
        Get a resource for a Copilot Space for a user

    .DESCRIPTION
        The Get-GitHubCopilotSpaceResourceForUser cmdlet invokes the GET method of the /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id} endpoint (Get a resource for a Copilot Space for a user)

        Gets a specific resource attached to a Copilot Space owned by a user.
        The authenticated user must have appropriate permissions to view the space.

        OAuth app tokens and personal access tokens (classic) need the 'read:user' scope to use this endpoint.

        Endpoint: GET /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}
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
        Get-GitHubCopilotSpaceResourceForUser -Username 'octocat' -SpaceNumber 1 -SpaceResourceId 1

        Invokes GET /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/get-resource-for-user
        Category: copilot-spaces / resources
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#get-a-resource-for-a-copilot-space-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceResourceForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotSpaceResourceForUser')]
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
            Method      = 'GET'
            Path        = '/users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}'
            OperationId = 'copilot-spaces/get-resource-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
