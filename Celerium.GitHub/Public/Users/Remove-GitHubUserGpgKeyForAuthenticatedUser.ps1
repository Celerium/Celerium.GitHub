function Remove-GitHubUserGpgKeyForAuthenticatedUser {
<#
    .SYNOPSIS
        Delete a GPG key for the authenticated user

    .DESCRIPTION
        The Remove-GitHubUserGpgKeyForAuthenticatedUser cmdlet invokes the DELETE method of the /user/gpg_keys/{gpg_key_id} endpoint (Delete a GPG key for the authenticated user)

        Removes a GPG key from the authenticated user's GitHub account.

        OAuth app tokens and personal access tokens (classic) need the 'admin:gpg_key' scope to use this endpoint.

        Endpoint: DELETE /user/gpg_keys/{gpg_key_id}
        API version: 2026-03-10

    .PARAMETER GpgKeyId
        The unique identifier of the GPG key.

        Path parameter [ gpg_key_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubUserGpgKeyForAuthenticatedUser -GpgKeyId 1

        Invokes DELETE /user/gpg_keys/{gpg_key_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/delete-gpg-key-for-authenticated-user
        Category: users / gpg-keys
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#delete-a-gpg-key-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserGpgKeyForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveUserGpgKeyForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$GpgKeyId,

        [string]$Accept
    )

    process {

        $PathMap = @{ GpgKeyId = 'gpg_key_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/user/gpg_keys/{gpg_key_id}'
            OperationId = 'users/delete-gpg-key-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a GPG key for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
