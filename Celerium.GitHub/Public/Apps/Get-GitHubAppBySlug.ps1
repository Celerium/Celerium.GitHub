function Get-GitHubAppBySlug {
<#
    .SYNOPSIS
        Get an app

    .DESCRIPTION
        The Get-GitHubAppBySlug cmdlet invokes the GET method of the /apps/{app_slug} endpoint (Get an app)

        [!NOTE]
        The ':app_slug' is just the URL-friendly name of your GitHub App. You can find this on the settings page for your GitHub App (e.g., 'https://github.com/settings/apps/:app_slug').

        Endpoint: GET /apps/{app_slug}
        API version: 2026-03-10

    .PARAMETER AppSlug
        The app_slug value of the request

        Path parameter [ app_slug ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubAppBySlug -AppSlug '<app_slug>'

        Invokes GET /apps/{app_slug}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/get-by-slug
        Category: apps / apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#get-an-app
        https://celerium.github.io/Celerium.GitHub/site/Apps/Get-GitHubAppBySlug.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHAppBySlug')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$AppSlug,

        [string]$Accept
    )

    process {

        $PathMap = @{ AppSlug = 'app_slug' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/apps/{app_slug}'
            OperationId = 'apps/get-by-slug'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
