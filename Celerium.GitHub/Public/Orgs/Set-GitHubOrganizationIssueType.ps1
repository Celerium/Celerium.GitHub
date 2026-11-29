function Set-GitHubOrganizationIssueType {
<#
    .SYNOPSIS
        Update issue type for an organization

    .DESCRIPTION
        The Set-GitHubOrganizationIssueType cmdlet invokes the PUT method of the /orgs/{org}/issue-types/{issue_type_id} endpoint (Update issue type for an organization)

        Updates an issue type for an organization.

        You can find out more about issue types in Managing issue types in an organization (https://docs.github.com/issues/tracking-your-work-with-issues/configuring-issues/managing-issue-types-in-an-organization).

        To use this endpoint, the authenticated user must be an administrator for the organization. OAuth app tokens and
        personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/issue-types/{issue_type_id}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER IssueTypeId
        The unique identifier of the issue type.

        Path parameter [ issue_type_id ]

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
        Set-GitHubOrganizationIssueType -Org 'github' -IssueTypeId 1 -Name 'Epic' -IsEnabled -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/issue-types/{issue_type_id}

    .EXAMPLE
        Set-GitHubOrganizationIssueType -Org 'github' -IssueTypeId 1 -Body @{ name = 'Epic' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/update-issue-type
        Category: orgs / issue-types

    .LINK
        https://docs.github.com/rest/orgs/issue-types?apiVersion=2026-03-10#update-issue-type-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationIssueType.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetOrganizationIssueType')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$IssueTypeId,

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

        $PathMap = @{ Org = 'org'; IssueTypeId = 'issue_type_id' }
        $BodyMap = @{ Name = 'name'; IsEnabled = 'is_enabled'; Description = 'description'; Color = 'color' }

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
            Method      = 'PUT'
            Path        = '/orgs/{org}/issue-types/{issue_type_id}'
            OperationId = 'orgs/update-issue-type'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Update issue type for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
