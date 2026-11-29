function New-GitHubAppScopeToken {
<#
    .SYNOPSIS
        Create a scoped access token

    .DESCRIPTION
        The New-GitHubAppScopeToken cmdlet invokes the POST method of the /applications/{client_id}/token/scoped endpoint (Create a scoped access token)

        Use a non-scoped user access token to create a repository-scoped and/or permission-scoped user access token. You can specify
        which repositories the token can access and which permissions are granted to the
        token.

        Invalid tokens will return '404 NOT FOUND'.

        Endpoint: POST /applications/{client_id}/token/scoped
        API version: 2026-03-10

    .PARAMETER ClientId
        The client ID of the GitHub app.

        Path parameter [ client_id ]

    .PARAMETER AccessToken
        The access token used to authenticate to the GitHub API.

        Required unless -Body is used

        Body property [ access_token ]

    .PARAMETER Target
        The name of the user or organization to scope the user access token to. Required unless 'target_id' is specified.

    .PARAMETER TargetId
        The ID of the user or organization to scope the user access token to. Required unless 'target' is specified.

        Body property [ target_id ]

    .PARAMETER Repositories
        The list of repository names to scope the user access token to. 'repositories' may not be specified if 'repository_ids' is specified.

    .PARAMETER RepositoryIds
        The list of repository IDs to scope the user access token to. 'repository_ids' may not be specified if 'repositories' is specified.

        Body property [ repository_ids ]

    .PARAMETER Permissions
        The permissions granted to the fine-grained access token.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubAppScopeToken -ClientId '<client_id>' -AccessToken 'e72e16c7e42f292c6912e7710c838347ae178b4a' -Body @{ key = 'value' }

        Invokes POST /applications/{client_id}/token/scoped

    .EXAMPLE
        New-GitHubAppScopeToken -ClientId '<client_id>' -Body @{ access_token = 'e72e16c7e42f292c6912e7710c838347ae178b4a' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/scope-token
        Category: apps / apps
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/apps?apiVersion=2026-03-10#create-a-scoped-access-token
        https://celerium.github.io/Celerium.GitHub/site/Apps/New-GitHubAppScopeToken.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewAppScopeToken')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$ClientId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$AccessToken,

        [string]$Target,

        [long]$TargetId,

        [string[]]$Repositories,

        [long[]]$RepositoryIds,

        [object]$Permissions,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ ClientId = 'client_id' }
        $BodyMap = @{ AccessToken = 'access_token'; Target = 'target'; TargetId = 'target_id'; Repositories = 'repositories'; RepositoryIds = 'repository_ids'; Permissions = 'permissions' }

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
            Path        = '/applications/{client_id}/token/scoped'
            OperationId = 'apps/scope-token'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a scoped access token')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
