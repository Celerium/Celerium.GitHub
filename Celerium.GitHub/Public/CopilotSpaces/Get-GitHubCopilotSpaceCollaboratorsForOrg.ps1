function Get-GitHubCopilotSpaceCollaboratorsForOrg {
<#
    .SYNOPSIS
        List collaborators for an organization Copilot Space

    .DESCRIPTION
        The Get-GitHubCopilotSpaceCollaboratorsForOrg cmdlet invokes the GET method of the /orgs/{org}/copilot-spaces/{space_number}/collaborators endpoint (List collaborators for an organization Copilot Space)

        Lists all collaborators for a specific Copilot Space owned by an organization. The authenticated user must have appropriate permissions to view collaborators.

        Each collaborator entry specifies which user or team has access to the space and at what level (reader, writer, or admin). The space owner (organization) is excluded from this list.

        Note: Team collaborators listed here are teams that are defined in the organization.

        OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space. They must also have been granted access to every repository referenced by resources in the space.

        Endpoint: GET /orgs/{org}/copilot-spaces/{space_number}/collaborators
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SpaceNumber
        The unique identifier of the Copilot Space.

        Path parameter [ space_number ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubCopilotSpaceCollaboratorsForOrg -Org 'github' -SpaceNumber 1

        Invokes GET /orgs/{org}/copilot-spaces/{space_number}/collaborators

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/list-collaborators-for-org
        Category: copilot-spaces / collaborators

    .LINK
        https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#list-collaborators-for-an-organization-copilot-space
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceCollaboratorsForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotSpaceCollaboratorsForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SpaceNumber = 'space_number' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/copilot-spaces/{space_number}/collaborators'
            OperationId = 'copilot-spaces/list-collaborators-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
