function New-GitHubUserIssueFieldForAuthenticatedUser {
<#
    .SYNOPSIS
        Create an issue field

    .DESCRIPTION
        The New-GitHubUserIssueFieldForAuthenticatedUser cmdlet invokes the POST method of the /user/issue-fields endpoint (Create an issue field)

        Creates a new issue field for the authenticated user's personal account.

        OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

        Endpoint: POST /user/issue-fields
        API version: 2026-03-10

    .PARAMETER Name
        Name of the issue field.

        Required unless -Body is used

    .PARAMETER DataType
        The data type of the issue field.

        Required unless -Body is used

        Body property [ data_type ]

        Allowed values:
        'text', 'date', 'single_select', 'multi_select', 'number'

    .PARAMETER Description
        Description of the issue field.

    .PARAMETER Visibility
        The visibility of the issue field. Can be 'restricted' (visible only to the owner and to collaborators on the repository the field is read through) or 'all' (visible to all users who can see issues). Defaults to 'restricted'.

        Allowed values:
        'restricted', 'all'

    .PARAMETER BodyOptions
        Options for select fields. Required when data_type is 'single_select' or 'multi_select'.

        Body property [ options ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubUserIssueFieldForAuthenticatedUser -Name 'Priority' -DataType 'text' -Body @{ key = 'value' }

        Invokes POST /user/issue-fields

    .EXAMPLE
        New-GitHubUserIssueFieldForAuthenticatedUser -Body @{ name = 'Priority' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/create-issue-field-for-authenticated-user
        Category: users / issue-fields
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#create-an-issue-field
        https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserIssueFieldForAuthenticatedUser.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewUserIssueFieldForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('text', 'date', 'single_select', 'multi_select', 'number')]
        [string]$DataType,

        [string]$Description,

        [ValidateSet('restricted', 'all')]
        [string]$Visibility,

        [object[]]$BodyOptions,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ Name = 'name'; DataType = 'data_type'; Description = 'description'; Visibility = 'visibility'; BodyOptions = 'options' }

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
            Path        = '/user/issue-fields'
            OperationId = 'users/create-issue-field-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create an issue field')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
