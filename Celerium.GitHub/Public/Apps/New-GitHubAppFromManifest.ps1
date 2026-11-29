function New-GitHubAppFromManifest {
<#
    .SYNOPSIS
        Create a GitHub App from a manifest

    .DESCRIPTION
        The New-GitHubAppFromManifest cmdlet invokes the POST method of the /app-manifests/{code}/conversions endpoint (Create a GitHub App from a manifest)

        Use this endpoint to complete the handshake necessary when implementing the GitHub App Manifest flow (https://docs.github.com/apps/building-github-apps/creating-github-apps-from-a-manifest/). When you create a GitHub App with the manifest flow, you receive a temporary 'code' used to retrieve the GitHub App's 'id', 'pem' (private key), and 'webhook_secret'.

        Endpoint: POST /app-manifests/{code}/conversions
        API version: 2026-03-10

    .PARAMETER Code
        The code value of the request

        Path parameter [ code ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubAppFromManifest -Code '<code>'

        Invokes POST /app-manifests/{code}/conversions

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/create-from-manifest
        Category: apps / apps
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-a-github-app-from-a-manifest
        https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppFromManifest.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewAppFromManifest')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Code,

        [string]$Accept
    )

    process {

        $PathMap = @{ Code = 'code' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/app-manifests/{code}/conversions'
            OperationId = 'apps/create-from-manifest'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a GitHub App from a manifest')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
