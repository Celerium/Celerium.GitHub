function New-GitHubUserSshSigningKeyForAuthenticatedUser {
<#
    .SYNOPSIS
        Create a SSH signing key for the authenticated user

    .DESCRIPTION
        The New-GitHubUserSshSigningKeyForAuthenticatedUser cmdlet invokes the POST method of the /user/ssh_signing_keys endpoint (Create a SSH signing key for the authenticated user)

        Creates an SSH signing key for the authenticated user's GitHub account.

        OAuth app tokens and personal access tokens (classic) need the 'write:ssh_signing_key' scope to use this endpoint.

        Endpoint: POST /user/ssh_signing_keys
        API version: 2026-03-10

    .PARAMETER Key
        The public SSH key to add to your GitHub account. For more information, see "Checking for existing SSH keys (https://docs.github.com/authentication/connecting-to-github-with-ssh/checking-for-existing-ssh-keys)."

        Required unless -Body is used

    .PARAMETER Title
        A descriptive name for the new key.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubUserSshSigningKeyForAuthenticatedUser -Key '2Sg8iYjAxxmI2LvUXpJjkYrMxURPc8r+dB7TJyvv1234' -Body @{ key = 'value' }

        Invokes POST /user/ssh_signing_keys

    .EXAMPLE
        New-GitHubUserSshSigningKeyForAuthenticatedUser -Body @{ key = '2Sg8iYjAxxmI2LvUXpJjkYrMxURPc8r+dB7TJyvv1234' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/create-ssh-signing-key-for-authenticated-user
        Category: users / ssh-signing-keys
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#create-a-ssh-signing-key-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserSshSigningKeyForAuthenticatedUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewUserSshSigningKeyForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Key,

        [string]$Title,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Key = 'key'; Title = 'title' }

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
            Path        = '/user/ssh_signing_keys'
            OperationId = 'users/create-ssh-signing-key-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a SSH signing key for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
