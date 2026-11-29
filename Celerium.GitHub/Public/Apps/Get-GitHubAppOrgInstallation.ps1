function Get-GitHubAppOrgInstallation {
<#
    .SYNOPSIS
        Get an organization installation for the authenticated app

    .DESCRIPTION
        The Get-GitHubAppOrgInstallation cmdlet invokes the GET method of the /orgs/{org}/installation endpoint (Get an organization installation for the authenticated app)

        Enables an authenticated GitHub App to find the organization's installation information.

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: GET /orgs/{org}/installation
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAppOrgInstallation -Org 'github'

        Invokes GET /orgs/{org}/installation

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/get-org-installation
        Category: apps / apps
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-organization-installation-for-the-authenticated-app
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppOrgInstallation.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppOrgInstallation')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/orgs/{org}/installation'
            OperationId = 'apps/get-org-installation'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
