function Remove-GitHubAppAuthorization {
<#
    .SYNOPSIS
        Delete an app authorization

    .DESCRIPTION
        The Remove-GitHubAppAuthorization cmdlet invokes the DELETE method of the /applications/{client_id}/grant endpoint (Delete an app authorization)

        OAuth and GitHub application owners can revoke a grant for their application and a specific user. You must provide a valid OAuth 'access_token' as an input parameter and the grant for the token's owner will be deleted.
        Deleting an application's grant will also delete all OAuth tokens associated with the application for the user. Once deleted, the application will have no access to the user's account and will no longer be listed on the application authorizations settings screen within GitHub (https://github.com/settings/applications#authorized).

        Endpoint: DELETE /applications/{client_id}/grant
        API version: 2026-03-10

    .PARAMETER ClientId
        The client ID of the GitHub app.

        Path parameter [ client_id ]

    .PARAMETER AccessToken
        The OAuth access token used to authenticate to the GitHub API.

        Required unless -Body is used

        Body property [ access_token ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubAppAuthorization -ClientId '<client_id>' -AccessToken 'e72e16c7e42f292c6912e7710c838347ae178b4a' -Body @{ key = 'value' }

        Invokes DELETE /applications/{client_id}/grant

    .EXAMPLE
        Remove-GitHubAppAuthorization -ClientId '<client_id>' -Body @{ access_token = 'e72e16c7e42f292c6912e7710c838347ae178b4a' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: apps/delete-authorization
        Category: apps / oauth-applications
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/apps/oauth-applications?apiVersion=2026-03-10#delete-an-app-authorization
        https://celerium.github.io/Celerium.GitHub/site/Apps/Remove-GitHubAppAuthorization.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveAppAuthorization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$ClientId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$AccessToken,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ ClientId = 'client_id' }
        $BodyMap = @{ AccessToken = 'access_token' }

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
            Method      = 'DELETE'
            Path        = '/applications/{client_id}/grant'
            OperationId = 'apps/delete-authorization'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an app authorization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
