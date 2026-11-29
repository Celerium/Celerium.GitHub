function New-GitHubUserGpgKeyForAuthenticatedUser {
<#
    .SYNOPSIS
        Create a GPG key for the authenticated user

    .DESCRIPTION
        The New-GitHubUserGpgKeyForAuthenticatedUser cmdlet invokes the POST method of the /user/gpg_keys endpoint (Create a GPG key for the authenticated user)

        Adds a GPG key to the authenticated user's GitHub account.

        OAuth app tokens and personal access tokens (classic) need the 'write:gpg_key' scope to use this endpoint.

        Endpoint: POST /user/gpg_keys
        API version: 2026-03-10

    .PARAMETER ArmoredPublicKey
        A GPG key in ASCII-armored format.

        Required unless -Body is used

        Body property [ armored_public_key ]

    .PARAMETER Name
        A descriptive name for the new key.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubUserGpgKeyForAuthenticatedUser -ArmoredPublicKey '<armored_public_key>' -Body @{ key = 'value' }

        Invokes POST /user/gpg_keys

    .EXAMPLE
        New-GitHubUserGpgKeyForAuthenticatedUser -Body @{ armored_public_key = '<armored_public_key>' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/create-gpg-key-for-authenticated-user
        Category: users / gpg-keys
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#create-a-gpg-key-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserGpgKeyForAuthenticatedUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewUserGpgKeyForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$ArmoredPublicKey,

        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ ArmoredPublicKey = 'armored_public_key'; Name = 'name' }

        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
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
            Path        = '/user/gpg_keys'
            OperationId = 'users/create-gpg-key-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a GPG key for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
