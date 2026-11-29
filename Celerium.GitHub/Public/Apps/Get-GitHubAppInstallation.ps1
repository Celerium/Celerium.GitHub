function Get-GitHubAppInstallation {
<#
    .SYNOPSIS
        Get an installation for the authenticated app

    .DESCRIPTION
        The Get-GitHubAppInstallation cmdlet invokes the GET method of the /app/installations/{installation_id} endpoint (Get an installation for the authenticated app)

        Enables an authenticated GitHub App to find an installation's information using the installation id.

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: GET /app/installations/{installation_id}
        API version: 2026-03-10

    .PARAMETER InstallationId
        The unique identifier of the installation.

        Path parameter [ installation_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAppInstallation -InstallationId 1

        Invokes GET /app/installations/{installation_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/get-installation
        Category: apps / apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-installation-for-the-authenticated-app
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppInstallation.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppInstallation')]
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
            Method      = 'GET'
            Path        = '/app/installations/{installation_id}'
            OperationId = 'apps/get-installation'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
