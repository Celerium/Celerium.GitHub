function New-GitHubProjectAddFieldForOrg {
<#
    .SYNOPSIS
        Add a field to an organization-owned project.

    .DESCRIPTION
        The New-GitHubProjectAddFieldForOrg cmdlet invokes the POST method of the /orgs/{org}/projectsV2/{project_number}/fields endpoint (Add a field to an organization-owned project.)

        Add a field to an organization-owned project.

        Endpoint: POST /orgs/{org}/projectsV2/{project_number}/fields
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER ProjectNumber
        The project's number.

        Path parameter [ project_number ]

    .PARAMETER Name
        The name of the field.

        Required unless -Body is used

    .PARAMETER DataType
        The field's data type.

        Required unless -Body is used

        Body property [ data_type ]

        Allowed values:
        'text', 'number', 'date'

    .PARAMETER IssueFieldId
        The ID of the IssueField to create the field for.

        Body property [ issue_field_id ]

    .PARAMETER SingleSelectOptions
        The options available for single select fields. At least one option must be provided when creating a single select field.

        Body property [ single_select_options ]

    .PARAMETER IterationConfiguration
        The configuration for iteration fields.

        Body property [ iteration_configuration ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubProjectAddFieldForOrg -Org 'github' -ProjectNumber 1 -Name 'Team notes' -DataType 'text' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/projectsV2/{project_number}/fields

    .EXAMPLE
        New-GitHubProjectAddFieldForOrg -Org 'github' -ProjectNumber 1 -Body @{ name = 'Team notes' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: projects/add-field-for-org
        Category: projects / fields

    .LINK
        https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#add-a-field-to-an-organization-owned-project
        https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectAddFieldForOrg.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewProjectAddFieldForOrg')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [long]$ProjectNumber,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('text', 'number', 'date')]
        [string]$DataType,

        [long]$IssueFieldId,

        [object[]]$SingleSelectOptions,

        [object]$IterationConfiguration,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; ProjectNumber = 'project_number' }
        $BodyMap = @{ Name = 'name'; DataType = 'data_type'; IssueFieldId = 'issue_field_id'; SingleSelectOptions = 'single_select_options'; IterationConfiguration = 'iteration_configuration' }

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
            Path        = '/orgs/{org}/projectsV2/{project_number}/fields'
            OperationId = 'projects/add-field-for-org'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Add a field to an organization-owned project.')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
