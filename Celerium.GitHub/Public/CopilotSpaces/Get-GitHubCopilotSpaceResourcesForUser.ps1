function Get-GitHubCopilotSpaceResourcesForUser {
<#
    .SYNOPSIS
        List resources for a Copilot Space for a user

    .DESCRIPTION
        The Get-GitHubCopilotSpaceResourcesForUser cmdlet invokes the GET method of the /users/{username}/copilot-spaces/{space_number}/resources endpoint (List resources for a Copilot Space for a user)

        Lists all resources attached to a specific Copilot Space owned by a user.
        The authenticated user must have appropriate permissions to view the space.

        OAuth app tokens and personal access tokens (classic) need the 'read:user' scope to use this endpoint.

        Endpoint: GET /users/{username}/copilot-spaces/{space_number}/resources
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
        Get-GitHubCopilotSpaceResourcesForUser -Username 'octocat' -SpaceNumber 1

        Invokes GET /users/{username}/copilot-spaces/{space_number}/resources

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/list-resources-for-user
        Category: copilot-spaces / resources
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#list-resources-for-a-copilot-space-for-a-user
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceResourcesForUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotSpaceResourcesForUser')]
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
            Path        = '/users/{username}/copilot-spaces/{space_number}/resources'
            OperationId = 'copilot-spaces/list-resources-for-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
