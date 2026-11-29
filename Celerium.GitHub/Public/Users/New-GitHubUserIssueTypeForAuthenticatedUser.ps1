function New-GitHubUserIssueTypeForAuthenticatedUser {
<#
    .SYNOPSIS
        Create an issue type

    .DESCRIPTION
        The New-GitHubUserIssueTypeForAuthenticatedUser cmdlet invokes the POST method of the /user/issue-types endpoint (Create an issue type)

        Creates a new issue type for the authenticated user's personal account.

        OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

        Endpoint: POST /user/issue-types
        API version: 2026-03-10

    .PARAMETER Name
        Name of the issue type.

        Required unless -Body is used

    .PARAMETER IsEnabled
        Whether or not the issue type is enabled.

        Required unless -Body is used

        Body property [ is_enabled ]

    .PARAMETER Description
        Description of the issue type.

    .PARAMETER Color
        Color for the issue type.

        Allowed values:
        'gray', 'blue', 'green', 'yellow', 'orange', 'red', 'pink', 'purple'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubUserIssueTypeForAuthenticatedUser -Name 'Epic' -IsEnabled -Body @{ key = 'value' }

        Invokes POST /user/issue-types

    .EXAMPLE
        New-GitHubUserIssueTypeForAuthenticatedUser -Body @{ name = 'Epic' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/create-issue-type-for-authenticated-user
        Category: users / issue-types
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#create-an-issue-type
        https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserIssueTypeForAuthenticatedUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewUserIssueTypeForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [switch]$IsEnabled,

        [string]$Description,

        [ValidateSet('gray', 'blue', 'green', 'yellow', 'orange', 'red', 'pink', 'purple')]
        [string]$Color,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Name = 'name'; IsEnabled = 'is_enabled'; Description = 'description'; Color = 'color' }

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
            Method      = 'POST'
            Path        = '/user/issue-types'
            OperationId = 'users/create-issue-type-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create an issue type')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
