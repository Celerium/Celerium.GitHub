function Remove-GitHubUserSshSigningKeyForAuthenticatedUser {
<#
    .SYNOPSIS
        Delete an SSH signing key for the authenticated user

    .DESCRIPTION
        The Remove-GitHubUserSshSigningKeyForAuthenticatedUser cmdlet invokes the DELETE method of the /user/ssh_signing_keys/{ssh_signing_key_id} endpoint (Delete an SSH signing key for the authenticated user)

        Deletes an SSH signing key from the authenticated user's GitHub account.

        OAuth app tokens and personal access tokens (classic) need the 'admin:ssh_signing_key' scope to use this endpoint.

        Endpoint: DELETE /user/ssh_signing_keys/{ssh_signing_key_id}
        API version: 2026-03-10

    .PARAMETER SshSigningKeyId
        The unique identifier of the SSH signing key.

        Path parameter [ ssh_signing_key_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubUserSshSigningKeyForAuthenticatedUser -SshSigningKeyId 1

        Invokes DELETE /user/ssh_signing_keys/{ssh_signing_key_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/delete-ssh-signing-key-for-authenticated-user
        Category: users / ssh-signing-keys
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#delete-an-ssh-signing-key-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserSshSigningKeyForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveUserSshSigningKeyForAuthenticatedUser')]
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
            Method      = 'DELETE'
            Path        = '/user/ssh_signing_keys/{ssh_signing_key_id}'
            OperationId = 'users/delete-ssh-signing-key-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete an SSH signing key for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
