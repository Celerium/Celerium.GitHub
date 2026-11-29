function New-GitHubOrganizationExternalPropertiesForReposRegisterOrganizationAppInstallation {
<#
    .SYNOPSIS
        Register an app installation for external custom properties

    .DESCRIPTION
        The New-GitHubOrganizationExternalPropertiesForReposRegisterOrganizationAppInstallation cmdlet invokes the POST method of the /orgs/{org}/properties/installations endpoint (Register an app installation for external custom properties)

        Registers a GitHub App installation so it can read and write external custom properties for an organization, and assigns it a display name.

        The display name must be 1 to 15 characters and contain only letters and numbers. Capitalization is preserved as entered.

        An app installation can only be registered once, and its display name can't be changed afterward. Calling with an app installation that has already been registered returns a '422' response with an 'already_exists' error code for 'installation_id'. If the display name is already in use by another app installation in the organization, the response is '422' with an 'already_exists' error code for 'display_name'. An invalid display name also returns '422'.

        The app installation being registered must have write or admin permission for organization external custom properties for repositories. If it doesn't, the response is '422'. This is the permission of the installation being registered, which isn't necessarily the caller.

        Uninstalling the GitHub App unregisters it, and removes the external custom properties it created.

        To use this endpoint, the authenticated caller must have the 'organization_external_properties_for_repos:admin' permission.

        Endpoint: POST /orgs/{org}/properties/installations
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER DisplayName
        The display name for this app installation's external custom properties in the organization. Must be 1 to 15 characters and contain only letters and numbers. Capitalization is preserved as entered. This can't be changed after the app installation is registered.

        Required unless -Body is used

        Body property [ display_name ]

    .PARAMETER InstallationId
        The unique identifier of the GitHub App installation to register for managing external custom properties. When authenticating as a GitHub App installation, this defaults to the authenticated installation and can be omitted. It is required for all other callers (users and fine-grained personal access tokens).

        Body property [ installation_id ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubOrganizationExternalPropertiesForReposRegisterOrganizationAppInstallation -Org 'github' -DisplayName 'Acme' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/properties/installations

    .EXAMPLE
        New-GitHubOrganizationExternalPropertiesForReposRegisterOrganizationAppInstallation -Org 'github' -Body @{ display_name = 'Acme' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/external-properties-for-repos-register-organization-app-installation
        Category: orgs / custom-properties

    .LINK
        https://docs.github.com/rest/orgs/custom-properties?apiVersion=2026-03-10#register-an-app-installation-for-external-custom-properties
        https://celerium.github.io/Celerium.GitHub/site/Orgs/New-GitHubOrganizationExternalPropertiesForReposRegisterOrganizationAppInstallation.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewOrganizationExternalPropertiesForReposRegisterOrganizationAppInstallation')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string]$DisplayName,

        [long]$InstallationId,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ DisplayName = 'display_name'; InstallationId = 'installation_id' }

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
            Path        = '/orgs/{org}/properties/installations'
            OperationId = 'orgs/external-properties-for-repos-register-organization-app-installation'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Register an app installation for external custom properties')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
