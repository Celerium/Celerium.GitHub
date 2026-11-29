function Set-GitHubAppSuspendInstallation {
<#
    .SYNOPSIS
        Suspend an app installation

    .DESCRIPTION
        The Set-GitHubAppSuspendInstallation cmdlet invokes the PUT method of the /app/installations/{installation_id}/suspended endpoint (Suspend an app installation)

        Suspends a GitHub App on a user, organization, or enterprise account, which blocks the app from accessing the account's resources. When a GitHub App is suspended, the app's access to the GitHub API or webhook events is blocked for that account.

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: PUT /app/installations/{installation_id}/suspended
        API version: 2026-03-10

    .PARAMETER InstallationId
        The unique identifier of the installation.

        Path parameter [ installation_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubAppSuspendInstallation -InstallationId 1

        Invokes PUT /app/installations/{installation_id}/suspended

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/suspend-installation
        Category: apps / apps
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#suspend-an-app-installation
        https://celerium.github.io/Celerium.GitHub/site/Apps/Set-GitHubAppSuspendInstallation.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetAppSuspendInstallation')]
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
            Method      = 'PUT'
            Path        = '/app/installations/{installation_id}/suspended'
            OperationId = 'apps/suspend-installation'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Suspend an app installation')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
