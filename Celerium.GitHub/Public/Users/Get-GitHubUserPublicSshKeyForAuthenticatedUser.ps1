function Get-GitHubUserPublicSshKeyForAuthenticatedUser {
<#
    .SYNOPSIS
        Get a public SSH key for the authenticated user

    .DESCRIPTION
        The Get-GitHubUserPublicSshKeyForAuthenticatedUser cmdlet invokes the GET method of the /user/keys/{key_id} endpoint (Get a public SSH key for the authenticated user)

        View extended details for a single public SSH key.

        OAuth app tokens and personal access tokens (classic) need the 'read:public_key' scope to use this endpoint.

        Endpoint: GET /user/keys/{key_id}
        API version: 2026-03-10

    .PARAMETER KeyId
        The unique identifier of the key.

        Path parameter [ key_id ]

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserPublicSshKeyForAuthenticatedUser -KeyId 1

        Invokes GET /user/keys/{key_id}

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/get-public-ssh-key-for-authenticated-user
        Category: users / keys
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/keys?apiVersion=2026-03-10#get-a-public-ssh-key-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserPublicSshKeyForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserPublicSshKeyForAuthenticatedUser')]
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
            Method      = 'GET'
            Path        = '/user/keys/{key_id}'
            OperationId = 'users/get-public-ssh-key-for-authenticated-user'
            PathParameters = $PathValues
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
