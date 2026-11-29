function Remove-GitHubActionsDisableSelectedRepositorySelfHostedRunnersOrganization {
<#
    .SYNOPSIS
        Remove a repository from the list of repositories allowed to use self-hosted runners in an organization

    .DESCRIPTION
        The Remove-GitHubActionsDisableSelectedRepositorySelfHostedRunnersOrganization cmdlet invokes the DELETE method of the /orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id} endpoint (Remove a repository from the list of repositories allowed to use self-hosted runners in an organization)

        Removes a repository from the list of repositories that are allowed to use self-hosted runners in an organization.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope or the "Actions policies" fine-grained permission to use this endpoint.

        Endpoint: DELETE /orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id}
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
        Remove-GitHubActionsDisableSelectedRepositorySelfHostedRunnersOrganization -Org 'github' -RepositoryId 1

        Invokes DELETE /orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/disable-selected-repository-self-hosted-runners-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#remove-a-repository-from-the-list-of-repositories-allowed-to-use-self-hosted-runners-in-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Remove-GitHubActionsDisableSelectedRepositorySelfHostedRunnersOrganization.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveActionsDisableSelectedRepositorySelfHostedRunnersOrganization')]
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
            Path        = '/orgs/{org}/actions/permissions/self-hosted-runners/repositories/{repository_id}'
            OperationId = 'actions/disable-selected-repository-self-hosted-runners-organization'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove a repository from the list of repositories allowed to use self-hosted runners in an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
