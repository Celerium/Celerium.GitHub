function Get-GitHubUserGpgKeyForAuthenticatedUser {
<#
    .SYNOPSIS
        Get a GPG key for the authenticated user

    .DESCRIPTION
        The Get-GitHubUserGpgKeyForAuthenticatedUser cmdlet invokes the GET method of the /user/gpg_keys/{gpg_key_id} endpoint (Get a GPG key for the authenticated user)

        View extended details for a single GPG key.

        OAuth app tokens and personal access tokens (classic) need the 'read:gpg_key' scope to use this endpoint.

        Endpoint: GET /user/gpg_keys/{gpg_key_id}
        API version: 2026-03-10

    .PARAMETER GpgKeyId
        The unique identifier of the GPG key.

        Path parameter [ gpg_key_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserGpgKeyForAuthenticatedUser -GpgKeyId 1

        Invokes GET /user/gpg_keys/{gpg_key_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/get-gpg-key-for-authenticated-user
        Category: users / gpg-keys
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/gpg-keys?apiVersion=2026-03-10#get-a-gpg-key-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserGpgKeyForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserGpgKeyForAuthenticatedUser')]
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
            Method      = 'GET'
            Path        = '/user/gpg_keys/{gpg_key_id}'
            OperationId = 'users/get-gpg-key-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
