function Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateOrganizationValues {
<#
    .SYNOPSIS
        Create or update external custom property values for organization repositories

    .DESCRIPTION
        The Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateOrganizationValues cmdlet invokes the PATCH method of the /orgs/{org}/properties/installations/values endpoint (Create or update external custom property values for organization repositories)

        Create new or update existing external custom property values for repositories in a batch that belong to an organization.
        Each target repository will have its external custom property values updated to match the values provided in the request.

        A maximum of 30 repositories can be updated in a single request.

        Using a value of 'null' for an external custom property will remove or 'unset' the property value from the repository.

        To use this endpoint, the authenticated GitHub App must have the 'organization_external_properties_for_repos:write' permission.

        Endpoint: PATCH /orgs/{org}/properties/installations/values
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER RepositoryNames
        The names of repositories that the external custom property values will be applied to.

        Required unless -Body is used

        Body property [ repository_names ]

    .PARAMETER Properties
        List of external custom property names and associated values to apply to the repositories.

        Required unless -Body is used

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateOrganizationValues -Org 'github' -RepositoryNames 'value1', 'value2' -Properties @(@{ key = 'value' }) -Body @{ key = 'value' }

        Invokes PATCH /orgs/{org}/properties/installations/values

    .EXAMPLE
        Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateOrganizationValues -Org 'github' -Body @{ repository_names = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/external-properties-for-repos-create-or-update-organization-values
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#create-or-update-external-custom-property-values-for-organization-repositories
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationExternalPropertiesForReposCreateOrUpdateOrganizationValues.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetOrganizationExternalPropertiesForReposCreateOrUpdateOrganizationValues')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string[]]$RepositoryNames,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [object[]]$Properties,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ RepositoryNames = 'repository_names'; Properties = 'properties' }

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
            Path        = '/orgs/{org}/properties/installations/values'
            OperationId = 'orgs/external-properties-for-repos-create-or-update-organization-values'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PATCH Create or update external custom property values for organization repositories')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
