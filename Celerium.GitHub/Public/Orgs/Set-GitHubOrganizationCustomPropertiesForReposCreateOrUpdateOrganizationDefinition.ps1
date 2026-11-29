function Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition {
<#
    .SYNOPSIS
        Create or update a custom property for an organization

    .DESCRIPTION
        The Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition cmdlet invokes the PUT method of the /orgs/{org}/properties/schema/{custom_property_name} endpoint (Create or update a custom property for an organization)

        Creates a new or updates an existing custom property that is defined for an organization.

        To use this endpoint, the authenticated user must be one of:
        - An administrator for the organization.
        - A user, or a user on a team, with the fine-grained permission of 'custom_properties_org_definitions_manager' in the organization.

        Endpoint: PUT /orgs/{org}/properties/schema/{custom_property_name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER CustomPropertyName
        The custom property name

        Path parameter [ custom_property_name ]

    .PARAMETER ValueType
        The type of the value for the property

        Required unless -Body is used

        Body property [ value_type ]

        Allowed values:
        'string', 'single_select', 'multi_select', 'true_false', 'url'

    .PARAMETER Required
        Whether the property is required.

    .PARAMETER DefaultValue
        Default value of the property

        Body property [ default_value ]

    .PARAMETER Description
        Short description of the property

    .PARAMETER AllowedValues
        An ordered list of the allowed values of the property.
        The property can have up to 200 allowed values.

        Body property [ allowed_values ]

    .PARAMETER ValuesEditableBy
        Who can edit the values of the property

        Body property [ values_editable_by ]

        Allowed values:
        'org_actors', 'org_and_repo_actors'

    .PARAMETER Regex
        A regular expression (RE2 syntax) that values of the property must match.
        Only supported for properties with a 'value_type' of 'string'.

    .PARAMETER RequireExplicitValues
        Whether setting properties values is mandatory

        Body property [ require_explicit_values ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition -Org 'github' -CustomPropertyName '<custom_property_name>' -ValueType 'string' -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/properties/schema/{custom_property_name}

    .EXAMPLE
        Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition -Org 'github' -CustomPropertyName '<custom_property_name>' -Body @{ value_type = 'string' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/custom-properties-for-repos-create-or-update-organization-definition
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-a-custom-property-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetOrganizationCustomPropertiesForReposCreateOrUpdateOrganizationDefinition')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$CustomPropertyName,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('string', 'single_select', 'multi_select', 'true_false', 'url')]
        [string]$ValueType,

        [switch]$Required,

        [object]$DefaultValue,

        [string]$Description,

        [string[]]$AllowedValues,

        [ValidateSet('org_actors', 'org_and_repo_actors')]
        [string]$ValuesEditableBy,

        [string]$Regex,

        [switch]$RequireExplicitValues,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; CustomPropertyName = 'custom_property_name' }
        $BodyMap = @{ ValueType = 'value_type'; Required = 'required'; DefaultValue = 'default_value'; Description = 'description'; AllowedValues = 'allowed_values'; ValuesEditableBy = 'values_editable_by'; Regex = 'regex'; RequireExplicitValues = 'require_explicit_values' }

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
            Path        = '/orgs/{org}/properties/schema/{custom_property_name}'
            OperationId = 'orgs/custom-properties-for-repos-create-or-update-organization-definition'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Create or update a custom property for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
