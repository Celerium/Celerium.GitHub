function Remove-GitHubCopilotSpaceForOrg {
<#
    .SYNOPSIS
        Delete an organization Copilot Space

    .DESCRIPTION
        The Remove-GitHubCopilotSpaceForOrg cmdlet invokes the DELETE method of the /orgs/{org}/copilot-spaces/{space_number} endpoint (Delete an organization Copilot Space)

        Deletes a Copilot Space owned by an organization. The authenticated user must have permissions to delete spaces in the organization.

        Warning: This action is permanent and cannot be undone. Deleting a Copilot Space will remove all associated resources and configurations.

        Organization members with appropriate permissions can delete Copilot Spaces owned by their organization.

        OAuth app tokens and personal access tokens (classic) need both the 'read:org' and 'repo' scopes to use this endpoint.

        Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space. They must also have been granted access to every repository referenced by resources in the space.

        Endpoint: DELETE /orgs/{org}/copilot-spaces/{space_number}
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
        Remove-GitHubCopilotSpaceForOrg -Org 'github' -SpaceNumber 1

        Invokes DELETE /orgs/{org}/copilot-spaces/{space_number}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot-spaces/delete-for-org
        Category: copilot-spaces / copilot-spaces

    .LINK
        https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#delete-an-organization-copilot-space
        https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Remove-GitHubCopilotSpaceForOrg.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCopilotSpaceForOrg')]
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
            Method      = 'DELETE'
            Path        = '/orgs/{org}/copilot-spaces/{space_number}'
            OperationId = 'copilot-spaces/delete-for-org'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an organization Copilot Space')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
