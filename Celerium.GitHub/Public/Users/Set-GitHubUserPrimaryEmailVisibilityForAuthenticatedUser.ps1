function Set-GitHubUserPrimaryEmailVisibilityForAuthenticatedUser {
<#
    .SYNOPSIS
        Set primary email visibility for the authenticated user

    .DESCRIPTION
        The Set-GitHubUserPrimaryEmailVisibilityForAuthenticatedUser cmdlet invokes the PATCH method of the /user/email/visibility endpoint (Set primary email visibility for the authenticated user)

        Sets the visibility for your primary email addresses.

        Endpoint: PATCH /user/email/visibility
        API version: 2026-03-10

    .PARAMETER Visibility
        Denotes whether an email is publicly visible.

        Required unless -Body is used

        Allowed values:
        'public', 'private'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubUserPrimaryEmailVisibilityForAuthenticatedUser -Visibility 'public' -Body @{ key = 'value' }

        Invokes PATCH /user/email/visibility

    .EXAMPLE
        Set-GitHubUserPrimaryEmailVisibilityForAuthenticatedUser -Body @{ visibility = 'public' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/set-primary-email-visibility-for-authenticated-user
        Category: users / emails
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#set-primary-email-visibility-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Set-GitHubUserPrimaryEmailVisibilityForAuthenticatedUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetUserPrimaryEmailVisibilityForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('public', 'private')]
        [string]$Visibility,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Visibility = 'visibility' }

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
            Method      = 'PATCH'
            Path        = '/user/email/visibility'
            OperationId = 'users/set-primary-email-visibility-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Set primary email visibility for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
