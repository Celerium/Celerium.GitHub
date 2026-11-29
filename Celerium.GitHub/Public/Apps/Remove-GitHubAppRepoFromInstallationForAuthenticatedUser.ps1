function Remove-GitHubAppRepoFromInstallationForAuthenticatedUser {
<#
    .SYNOPSIS
        Remove a repository from an app installation

    .DESCRIPTION
        The Remove-GitHubAppRepoFromInstallationForAuthenticatedUser cmdlet invokes the DELETE method of the /user/installations/{installation_id}/repositories/{repository_id} endpoint (Remove a repository from an app installation)

        Remove a single repository from an installation. The authenticated user must have admin access to the repository. The installation must have the 'repository_selection' of 'selected'.

        To use a PAT (classic) with this endpoint, the 'repo' scope is required

        Endpoint: DELETE /user/installations/{installation_id}/repositories/{repository_id}
        API version: 2026-03-10

    .PARAMETER InstallationId
        The unique identifier of the installation.

        Path parameter [ installation_id ]

    .PARAMETER RepositoryId
        The unique identifier of the repository.

        Path parameter [ repository_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubAppRepoFromInstallationForAuthenticatedUser -InstallationId 1 -RepositoryId 1

        Invokes DELETE /user/installations/{installation_id}/repositories/{repository_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/remove-repo-from-installation-for-authenticated-user
        Category: apps / installations

    .LINK
        https://docs.github.com/rest/apps/installations?apiVersion=2026-03-10#remove-a-repository-from-an-app-installation
        https://celerium.github.io/Celerium.GitHub/site/Apps/Remove-GitHubAppRepoFromInstallationForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveAppRepoFromInstallationForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$InstallationId,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$RepositoryId,

        [string]$Accept
    )

    process {

        $PathMap = @{ InstallationId = 'installation_id'; RepositoryId = 'repository_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/user/installations/{installation_id}/repositories/{repository_id}'
            OperationId = 'apps/remove-repo-from-installation-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Remove a repository from an app installation')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
