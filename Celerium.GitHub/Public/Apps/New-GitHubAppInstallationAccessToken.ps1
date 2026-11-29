function New-GitHubAppInstallationAccessToken {
<#
    .SYNOPSIS
        Create an installation access token for an app

    .DESCRIPTION
        The New-GitHubAppInstallationAccessToken cmdlet invokes the POST method of the /app/installations/{installation_id}/access_tokens endpoint (Create an installation access token for an app)

        Creates an installation access token that enables a GitHub App to make authenticated API requests for the app's installation on an organization or individual account. Installation tokens expire one hour from the time you create them. Using an expired token produces a status code of '401 - Unauthorized', and requires creating a new installation token. By default the installation token has access to all repositories that the installation can access.
        [!NOTE]
        Starting April 27, 2026, GitHub began a staged rollout of a stateless format ('ghs_APPID_JWT') to all newly minted GitHub App installation tokens, making them more performant and improving the reliability of our API surface. If your application expects or relies on installation tokens being exactly 40 characters long, it may not handle this new token format correctly. You can now validate your apps and workflows using a temporary request header that lets you enable the token format on demand. For more information about the temporary header, see the GitHub blog (https://github.blog/changelog/2026-05-15-github-app-installation-tokens-per-request-override-header).

        Optionally, you can use the 'repositories' or 'repository_ids' body parameters to specify individual repositories that the installation access token can access. If you don't use 'repositories' or 'repository_ids' to grant access to specific repositories, the installation access token will have access to all repositories that the installation was granted access to. The installation access token cannot be granted access to repositories that the installation was not granted access to. Up to 500 repositories can be listed in this manner.

        Optionally, use the 'permissions' body parameter to specify the permissions that the installation access token should have. If 'permissions' is not specified, the installation access token will have all of the permissions that were granted to the app. The installation access token cannot be granted permissions that the app was not granted.

        You must use a JWT (https://docs.github.com/apps/building-github-apps/authenticating-with-github-apps/#authenticating-as-a-github-app) to access this endpoint.

        Endpoint: POST /app/installations/{installation_id}/access_tokens
        API version: 2026-03-10

    .PARAMETER InstallationId
        The unique identifier of the installation.

        Path parameter [ installation_id ]

    .PARAMETER Repositories
        List of repository names that the token should have access to

    .PARAMETER RepositoryIds
        List of repository IDs that the token should have access to

        Body property [ repository_ids ]

    .PARAMETER Permissions
        The permissions granted to the fine-grained access token.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubAppInstallationAccessToken -InstallationId 1

        Invokes POST /app/installations/{installation_id}/access_tokens

    .EXAMPLE
        New-GitHubAppInstallationAccessToken -InstallationId 1 -Body @{ repositories = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/create-installation-access-token
        Category: apps / apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-an-installation-access-token-for-an-app
        https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppInstallationAccessToken.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewAppInstallationAccessToken')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$InstallationId,

        [string[]]$Repositories,

        [long[]]$RepositoryIds,

        [object]$Permissions,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ InstallationId = 'installation_id' }
        $BodyMap = @{ Repositories = 'repositories'; RepositoryIds = 'repository_ids'; Permissions = 'permissions' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
        }

        $RequestBody = $null
        if ($PSBoundParameters.ContainsKey('Body')) { $RequestBody = $Body }
        if ($BodyValues.Count) {
            $MergedBody = [ordered]@{}
            if ($RequestBody -is [System.Collections.IDictionary]) { foreach ($BodyKey in $RequestBody.Keys) { $MergedBody[$BodyKey] = $RequestBody[$BodyKey] } }
            elseif ($RequestBody -is [pscustomobject]) { foreach ($BodyProperty in $RequestBody.PSObject.Properties) { $MergedBody[$BodyProperty.Name] = $BodyProperty.Value } }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/app/installations/{installation_id}/access_tokens'
            OperationId = 'apps/create-installation-access-token'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create an installation access token for an app')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
