function New-GitHubOrganizationIssueField {
<#
    .SYNOPSIS
        Create issue field for an organization

    .DESCRIPTION
        The New-GitHubOrganizationIssueField cmdlet invokes the POST method of the /orgs/{org}/issue-fields endpoint (Create issue field for an organization)

        Creates a new issue field for an organization.

        You can find out more about issue fields in Managing issue fields in an organization (https://docs.github.com/issues/tracking-your-work-with-issues/using-issues/managing-issue-fields-in-an-organization).

        To use this endpoint, the authenticated user must be an administrator for the organization. OAuth app tokens and
        personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: POST /orgs/{org}/issue-fields
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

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
        The visibility of the issue field. Can be 'restricted' (visible to organization members and to collaborators on the repository the field is read through) or 'all' (visible to all users who can see issues). 'organization_members_only' is deprecated. Use 'restricted' instead. Removal will be announced for a future REST API version; existing REST API versions will continue to support this value. Only used when the visibility settings feature is enabled. Defaults to 'organization_members_only'.

        Allowed values:
        'organization_members_only', 'all', 'restricted'

    .PARAMETER BodyOptions
        Options for select fields. Required when data_type is 'single_select' or 'multi_select'.

        Body property [ options ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubOrganizationIssueField -Org 'github' -Name 'Priority' -DataType 'text' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/issue-fields

    .EXAMPLE
        New-GitHubOrganizationIssueField -Org 'github' -Body @{ name = 'Priority' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/create-issue-field
        Category: orgs / issue-fields

    .LINK
        https://docs.github.com/rest/orgs/issue-fields?apiVersion=2026-03-10#create-issue-field-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationIssueField.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewOrganizationIssueField')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('text', 'date', 'single_select', 'multi_select', 'number')]
        [string]$DataType,

        [string]$Description,

        [ValidateSet('organization_members_only', 'all', 'restricted')]
        [string]$Visibility,

        [object[]]$BodyOptions,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Name = 'name'; DataType = 'data_type'; Description = 'description'; Visibility = 'visibility'; BodyOptions = 'options' }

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
            Method      = 'POST'
            Path        = '/orgs/{org}/issue-fields'
            OperationId = 'orgs/create-issue-field'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create issue field for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
