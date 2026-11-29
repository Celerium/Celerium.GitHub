function Get-GitHubUserSshSigningKeyForAuthenticatedUser {
<#
    .SYNOPSIS
        Get an SSH signing key for the authenticated user

    .DESCRIPTION
        The Get-GitHubUserSshSigningKeyForAuthenticatedUser cmdlet invokes the GET method of the /user/ssh_signing_keys/{ssh_signing_key_id} endpoint (Get an SSH signing key for the authenticated user)

        Gets extended details for an SSH signing key.

        OAuth app tokens and personal access tokens (classic) need the 'read:ssh_signing_key' scope to use this endpoint.

        Endpoint: GET /user/ssh_signing_keys/{ssh_signing_key_id}
        API version: 2026-03-10

    .PARAMETER SshSigningKeyId
        The unique identifier of the SSH signing key.

        Path parameter [ ssh_signing_key_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserSshSigningKeyForAuthenticatedUser -SshSigningKeyId 1

        Invokes GET /user/ssh_signing_keys/{ssh_signing_key_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/get-ssh-signing-key-for-authenticated-user
        Category: users / ssh-signing-keys
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#get-an-ssh-signing-key-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserSshSigningKeyForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserSshSigningKeyForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$SshSigningKeyId,

        [string]$Accept
    )

    process {

        $PathMap = @{ SshSigningKeyId = 'ssh_signing_key_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/ssh_signing_keys/{ssh_signing_key_id}'
            OperationId = 'users/get-ssh-signing-key-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
