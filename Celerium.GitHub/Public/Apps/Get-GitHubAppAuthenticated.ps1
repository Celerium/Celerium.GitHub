function Get-GitHubAppAuthenticated {
<#
    .SYNOPSIS
        Get the authenticated app

    .DESCRIPTION
        The Get-GitHubAppAuthenticated cmdlet invokes the GET method of the /app endpoint (Get the authenticated app)

        Returns the GitHub App associated with the authentication credentials used. To see how many app installations are associated with this GitHub App, see the 'installations_count' in the response. For more details about your app's installations, see the "List installations for the authenticated app (https://docs.github.com/rest/apps/apps#list-installations-for-the-authenticated-app)" endpoint.

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: GET /app
        API version: 2026-03-10

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAppAuthenticated

        Invokes GET /app

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/get-authenticated
        Category: apps / apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-the-authenticated-app
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppAuthenticated.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppAuthenticated')]
    param (
        [string]$Accept
    )

    process {

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/app'
            OperationId = 'apps/get-authenticated'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
