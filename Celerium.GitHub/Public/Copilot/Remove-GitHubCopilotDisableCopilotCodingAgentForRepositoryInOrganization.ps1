function Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization {
<#
    .SYNOPSIS
        Disable a repository for Copilot cloud agent in an organization

    .DESCRIPTION
        The Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization cmdlet invokes the DELETE method of the /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id} endpoint (Disable a repository for Copilot cloud agent in an organization)

        [!NOTE]
        This endpoint is in public preview and is subject to change.

        Removes a repository from the list of selected repositories enabled for Copilot
        cloud agent in an organization. This method can only be called when the
        cloud agent repository policy is set to 'selected'.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scopes to use this endpoint.

        Endpoint: DELETE /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RepositoryId
        The unique identifier of the repository.

        Path parameter [ repository_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization -Org 'github' -RepositoryId 1

        Invokes DELETE /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: copilot/disable-copilot-coding-agent-for-repository-in-organization
        Category: copilot / copilot-coding-agent-management

    .LINK
        https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#disable-a-repository-for-copilot-cloud-agent-in-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveCopilotDisableCopilotCodingAgentForRepositoryInOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RepositoryId,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; RepositoryId = 'repository_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}'
            OperationId = 'copilot/disable-copilot-coding-agent-for-repository-in-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Disable a repository for Copilot cloud agent in an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
