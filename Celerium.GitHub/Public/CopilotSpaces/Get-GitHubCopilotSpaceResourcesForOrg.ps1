function Get-GitHubCopilotSpaceResourcesForOrg {
<#
    .SYNOPSIS
        List resources for an organization Copilot Space

    .DESCRIPTION
        The Get-GitHubCopilotSpaceResourcesForOrg cmdlet invokes the GET method of the /orgs/{org}/copilot-spaces/{space_number}/resources endpoint (List resources for an organization Copilot Space)

        Lists all resources attached to a specific Copilot Space owned by an organization.
        The authenticated user must have appropriate permissions to view the space.

        OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

        Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space. They must also have been granted access to every repository referenced by resources in the space.

        Endpoint: GET /orgs/{org}/copilot-spaces/{space_number}/resources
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
        Get-GitHubCopilotSpaceResourcesForOrg -Org 'github' -SpaceNumber 1

        Invokes GET /orgs/{org}/copilot-spaces/{space_number}/resources

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/list-resources-for-org
        Category: copilot-spaces / resources

    .LINK
        https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#list-resources-for-an-organization-copilot-space
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceResourcesForOrg.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHCopilotSpaceResourcesForOrg')]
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
            Path        = '/orgs/{org}/copilot-spaces/{space_number}/resources'
            OperationId = 'copilot-spaces/list-resources-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
