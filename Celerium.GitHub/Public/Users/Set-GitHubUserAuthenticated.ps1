function Set-GitHubUserAuthenticated {
<#
    .SYNOPSIS
        Update the authenticated user

    .DESCRIPTION
        The Set-GitHubUserAuthenticated cmdlet invokes the PATCH method of the /user endpoint (Update the authenticated user)

        Note: If your email is set to private and you send an 'email' parameter as part of this request to update your profile, your privacy settings are still enforced: the email address will not be displayed on your public profile or via the API.

        Endpoint: PATCH /user
        API version: 2026-03-10

    .PARAMETER Name
        The new name of the user.

    .PARAMETER Email
        The publicly visible email address of the user.

    .PARAMETER Blog
        The new blog URL of the user.

    .PARAMETER TwitterUsername
        The new Twitter username of the user.

        Body property [ twitter_username ]

    .PARAMETER Company
        The new company of the user.

    .PARAMETER Location
        The new location of the user.

    .PARAMETER Hireable
        The new hiring availability of the user.

    .PARAMETER Bio
        The new short biography of the user.

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubUserAuthenticated

        Invokes PATCH /user

    .EXAMPLE
        Set-GitHubUserAuthenticated -Body @{ name = 'monalisa octocat' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/update-authenticated
        Category: users / users
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/users?apiVersion=2026-03-10#update-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Users/Set-GitHubUserAuthenticated.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetUserAuthenticated')]
    param (
        [string]$Name,

        [string]$Email,

        [string]$Blog,

        [string]$TwitterUsername,

        [string]$Company,

        [string]$Location,

        [switch]$Hireable,

        [string]$Bio,

        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Name = 'name'; Email = 'email'; Blog = 'blog'; TwitterUsername = 'twitter_username'; Company = 'company'; Location = 'location'; Hireable = 'hireable'; Bio = 'bio' }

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
            Path        = '/user'
            OperationId = 'users/update-authenticated'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
