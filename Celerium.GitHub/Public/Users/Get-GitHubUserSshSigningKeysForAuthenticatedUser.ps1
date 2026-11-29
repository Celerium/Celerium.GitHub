function Get-GitHubUserSshSigningKeysForAuthenticatedUser {
<#
    .SYNOPSIS
        List SSH signing keys for the authenticated user

    .DESCRIPTION
        The Get-GitHubUserSshSigningKeysForAuthenticatedUser cmdlet invokes the GET method of the /user/ssh_signing_keys endpoint (List SSH signing keys for the authenticated user)

        Lists the SSH signing keys for the authenticated user's GitHub account.

        OAuth app tokens and personal access tokens (classic) need the 'read:ssh_signing_key' scope to use this endpoint.

        Endpoint: GET /user/ssh_signing_keys
        API version: 2026-03-10

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubUserSshSigningKeysForAuthenticatedUser

        Invokes GET /user/ssh_signing_keys

    .EXAMPLE
        Get-GitHubUserSshSigningKeysForAuthenticatedUser -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/list-ssh-signing-keys-for-authenticated-user
        Category: users / ssh-signing-keys
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/ssh-signing-keys?apiVersion=2026-03-10#list-ssh-signing-keys-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Get-GitHubUserSshSigningKeysForAuthenticatedUser.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHUserSshSigningKeysForAuthenticatedUser')]
    param (
        [long]$PerPage,

        [long]$Page,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $QueryMap = @{ PerPage = 'per_page'; Page = 'page' }

        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/user/ssh_signing_keys'
            OperationId = 'users/list-ssh-signing-keys-for-authenticated-user'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
