function Remove-GitHubAppInstallation {
<#
    .SYNOPSIS
        Delete an installation for the authenticated app

    .DESCRIPTION
        The Remove-GitHubAppInstallation cmdlet invokes the DELETE method of the /app/installations/{installation_id} endpoint (Delete an installation for the authenticated app)

        Uninstalls a GitHub App on a user, organization, or enterprise account. If you prefer to temporarily suspend an app's access to your account's resources, then we recommend the "Suspend an app installation (https://docs.github.com/rest/apps/apps#suspend-an-app-installation)" endpoint.

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: DELETE /app/installations/{installation_id}
        API version: 2026-03-10

    .PARAMETER InstallationId
        The unique identifier of the installation.

        Path parameter [ installation_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubAppInstallation -InstallationId 1

        Invokes DELETE /app/installations/{installation_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/delete-installation
        Category: apps / apps
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#delete-an-installation-for-the-authenticated-app
        https://celerium.github.io/Celerium.GitHub/site/Apps/Remove-GitHubAppInstallation.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveAppInstallation')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$InstallationId,

        [string]$Accept
    )

    process {

        $PathMap = @{ InstallationId = 'installation_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/app/installations/{installation_id}'
            OperationId = 'apps/delete-installation'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an installation for the authenticated app')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
