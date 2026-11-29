function Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty {
<#
    .SYNOPSIS
        Create or update external custom property values for a property across organization repositories

    .DESCRIPTION
        The Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty cmdlet invokes the PATCH method of the /orgs/{org}/properties/installations/values/{property_name} endpoint (Create or update external custom property values for a property across organization repositories)

        Create new or update existing external custom property values for a single named property across repositories that belong to an organization.

        Up to 100 repository values can be updated in a single request. Repositories not included in the request are left unchanged.

        Using a value of 'null' for a repository will remove or 'unset' the property value for that repository. A request that only contains 'null' values for a property that does not yet exist is a no-op.

        To use this endpoint, the authenticated GitHub App must have the 'organization_external_properties_for_repos:write' permission.

        Endpoint: PATCH /orgs/{org}/properties/installations/values/{property_name}
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER PropertyName
        The name of the external custom property

        Path parameter [ property_name ]

    .PARAMETER RepositoryValues
        The names of repositories and the values that the named external custom property will be set to.

        Required unless -Body is used

        Body property [ repository_values ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty -Org 'github' -PropertyName '<property_name>' -RepositoryValues @(@{ key = 'value' }) -Body @{ key = 'value' }

        Invokes PATCH /orgs/{org}/properties/installations/values/{property_name}

    .EXAMPLE
        Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty -Org 'github' -PropertyName '<property_name>' -Body @{ repository_values = @(@{ key = 'value' }) }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/external-properties-for-repos-create-or-update-values-for-organization-property
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-external-custom-property-values-for-a-property-across-organization-repositories
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetOrganizationExternalPropertiesForReposCreateOrUpdateValuesForOrganizationProperty')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$PropertyName,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object[]]$RepositoryValues,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org'; PropertyName = 'property_name' }
        $BodyMap = @{ RepositoryValues = 'repository_values' }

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
            Path        = '/orgs/{org}/properties/installations/values/{property_name}'
            OperationId = 'orgs/external-properties-for-repos-create-or-update-values-for-organization-property'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Create or update external custom property values for a property across organization repositories')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
