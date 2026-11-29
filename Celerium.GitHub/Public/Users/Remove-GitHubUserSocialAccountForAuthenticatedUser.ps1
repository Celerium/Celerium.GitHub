function Remove-GitHubUserSocialAccountForAuthenticatedUser {
<#
    .SYNOPSIS
        Delete social accounts for the authenticated user

    .DESCRIPTION
        The Remove-GitHubUserSocialAccountForAuthenticatedUser cmdlet invokes the DELETE method of the /user/social_accounts endpoint (Delete social accounts for the authenticated user)

        Deletes one or more social accounts from the authenticated user's profile.

        OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

        Endpoint: DELETE /user/social_accounts
        API version: 2026-03-10

    .PARAMETER AccountUrls
        Full URLs for the social media profiles to delete.

        Required unless -Body is used

        Body property [ account_urls ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Remove-GitHubUserSocialAccountForAuthenticatedUser -AccountUrls 'value1', 'value2' -Body @{ key = 'value' }

        Invokes DELETE /user/social_accounts

    .EXAMPLE
        Remove-GitHubUserSocialAccountForAuthenticatedUser -Body @{ account_urls = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/delete-social-account-for-authenticated-user
        Category: users / social-accounts

    .LINK
        https://docs.github.com/rest/users/social-accounts?apiVersion=2026-03-10#delete-social-accounts-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Remove-GitHubUserSocialAccountForAuthenticatedUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'High', PositionalBinding = $false)]
    [Alias('Get-GHRemoveUserSocialAccountForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string[]]$AccountUrls,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ AccountUrls = 'account_urls' }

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
            Method      = 'DELETE'
            Path        = '/user/social_accounts'
            OperationId = 'users/delete-social-account-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'DELETE Delete social accounts for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
