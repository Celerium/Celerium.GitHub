function Get-GitHubCopilotSpaceResourceForOrg {
<#
    .SYNOPSIS
        Get a resource for an organization Copilot Space

    .DESCRIPTION
        The Get-GitHubCopilotSpaceResourceForOrg cmdlet invokes the GET method of the /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id} endpoint (Get a resource for an organization Copilot Space)

        Gets a specific resource attached to a Copilot Space owned by an organization.
        The authenticated user must have appropriate permissions to view the space.

        OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space. They must also have been granted access to every repository referenced by resources in the space.

        Endpoint: GET /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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
        Get-GitHubCopilotSpaceResourceForOrg -Org 'github' -SpaceNumber 1 -SpaceResourceId 1

        Invokes GET /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/get-resource-for-org
        Category: copilot-spaces / resources

    .LINK
        https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#get-a-resource-for-an-organization-copilot-space
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceResourceForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotSpaceResourceForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$SpaceNumber,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$SpaceResourceId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; SpaceNumber = 'space_number'; SpaceResourceId = 'space_resource_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}'
            OperationId = 'copilot-spaces/get-resource-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
