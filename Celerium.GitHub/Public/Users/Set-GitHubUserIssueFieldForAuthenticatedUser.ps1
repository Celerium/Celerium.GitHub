function Set-GitHubUserIssueFieldForAuthenticatedUser {
<#
    .SYNOPSIS
        Update an issue field

    .DESCRIPTION
        The Set-GitHubUserIssueFieldForAuthenticatedUser cmdlet invokes the PATCH method of the /user/issue-fields/{issue_field_id} endpoint (Update an issue field)

        Updates an issue field for the authenticated user.

        The authenticated user must own the issue field. OAuth app tokens and personal access tokens (classic)
        need the 'user' scope to use this endpoint.

        Endpoint: PATCH /user/issue-fields/{issue_field_id}
        API version: 2026-03-10

    .PARAMETER IssueFieldId
        The unique identifier of the issue field.

        Path parameter [ issue_field_id ]

    .PARAMETER Name
        Name of the issue field.

    .PARAMETER Description
        Description of the issue field.

    .PARAMETER Visibility
        The visibility of the issue field. Can be 'restricted' (visible only to the owner and to collaborators on the repository the field is read through) or 'all' (visible to all users who can see issues).

        Allowed values:
        'restricted', 'all'

    .PARAMETER BodyOptions
        Options for select fields. Only applicable when updating single_select or multi_select fields. When provided, this array replaces the entire existing set of options rather than adding to or updating individual options. To retain or update an existing option, include it in the array with its 'id'. Options sent without an 'id' are treated as new options and may cause existing options to be deleted and recreated.

        Body property [ options ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubUserIssueFieldForAuthenticatedUser -IssueFieldId 1

        Invokes PATCH /user/issue-fields/{issue_field_id}

    .EXAMPLE
        Set-GitHubUserIssueFieldForAuthenticatedUser -IssueFieldId 1 -Body @{ name = 'Priority' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: users/update-issue-field-for-authenticated-user
        Category: users / issue-fields
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#update-an-issue-field
        https://celerium.github.io/Celerium.GitHub/site/Users/Set-GitHubUserIssueFieldForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetUserIssueFieldForAuthenticatedUser')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [long]$IssueFieldId,

        [string]$Name,

        [string]$Description,

        [ValidateSet('restricted', 'all')]
        [string]$Visibility,

        [object[]]$BodyOptions,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ IssueFieldId = 'issue_field_id' }
        $BodyMap = @{ Name = 'name'; Description = 'description'; Visibility = 'visibility'; BodyOptions = 'options' }

        $PathValues = @{}
        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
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
            Path        = '/user/issue-fields/{issue_field_id}'
            OperationId = 'users/update-issue-field-for-authenticated-user'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Update an issue field')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
