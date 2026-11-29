function New-GitHubUserAddEmailForAuthenticatedUser {
<#
    .SYNOPSIS
        Add an email address for the authenticated user

    .DESCRIPTION
        The New-GitHubUserAddEmailForAuthenticatedUser cmdlet invokes the POST method of the /user/emails endpoint (Add an email address for the authenticated user)

        OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

        Endpoint: POST /user/emails
        API version: 2026-03-10

    .PARAMETER Emails
        Adds one or more email addresses to your GitHub account. Must contain at least one email address. Note: Alternatively, you can pass a single email address or an 'array' of emails addresses directly, but we recommend that you pass an object using the 'emails' key.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubUserAddEmailForAuthenticatedUser

        Invokes POST /user/emails

    .EXAMPLE
        New-GitHubUserAddEmailForAuthenticatedUser -Body @{ emails = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/add-email-for-authenticated-user
        Category: users / emails
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/emails?apiVersion=2026-03-10#add-an-email-address-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserAddEmailForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewUserAddEmailForAuthenticatedUser')]
    param (
        [string[]]$Emails,

        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Emails = 'emails' }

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
            elseif ($null -ne $RequestBody) { throw 'The -Body value must be a hashtable or object when it is combined with other body parameters' }
            foreach ($BodyKey in @($BodyValues.Keys | Sort-Object)) { $MergedBody[$BodyKey] = $BodyValues[$BodyKey] }
            $RequestBody = $MergedBody
        }

        $RequestParameters = @{
            Method      = 'POST'
            Path        = '/user/emails'
            OperationId = 'users/add-email-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Add an email address for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
