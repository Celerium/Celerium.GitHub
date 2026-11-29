function Remove-GitHubUserPublicSshKeyForAuthenticatedUser {
<#
    .SYNOPSIS
        Delete a public SSH key for the authenticated user

    .DESCRIPTION
        The Remove-GitHubUserPublicSshKeyForAuthenticatedUser cmdlet invokes the DELETE method of the /user/keys/{key_id} endpoint (Delete a public SSH key for the authenticated user)

        Removes a public SSH key from the authenticated user's GitHub account.

        OAuth app tokens and personal access tokens (classic) need the 'admin:public_key' scope to use this endpoint.

        Endpoint: DELETE /user/keys/{key_id}
        API version: 2026-03-10

    .PARAMETER KeyId
        The unique identifier of the key.

        Path parameter [ key_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubUserPublicSshKeyForAuthenticatedUser -KeyId 1

        Invokes DELETE /user/keys/{key_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/delete-public-ssh-key-for-authenticated-user
        Category: users / keys
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#delete-a-public-ssh-key-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserPublicSshKeyForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveUserPublicSshKeyForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$KeyId,

        [string]$Accept
    )

    process {

        $PathMap = @{ KeyId = 'key_id' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'DELETE'
            Path        = '/user/keys/{key_id}'
            OperationId = 'users/delete-public-ssh-key-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete a public SSH key for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
