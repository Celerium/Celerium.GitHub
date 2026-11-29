function Set-GitHubOrganizationImmutableReleasesSettingsRepositories {
<#
    .SYNOPSIS
        Set selected repositories for immutable releases enforcement

    .DESCRIPTION
        The Set-GitHubOrganizationImmutableReleasesSettingsRepositories cmdlet invokes the PUT method of the /orgs/{org}/settings/immutable-releases/repositories endpoint (Set selected repositories for immutable releases enforcement)

        Replaces all repositories that have been selected for immutable releases enforcement in an organization. To use this endpoint, the organization immutable releases policy for 'enforced_repositories' must be configured to 'selected'.

        OAuth tokens and personal access tokens (classic) need the 'admin:org' or 'repo' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/settings/immutable-releases/repositories
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SelectedRepositoryIds
        An array of repository ids for which immutable releases enforcement should be applied. You can only provide a list of repository ids when the 'enforced_repositories' is set to 'selected'. You can add and remove individual repositories using the Enable a selected repository for immutable releases in an organization (https://docs.github.com/rest/orgs/orgs#enable-a-selected-repository-for-immutable-releases-in-an-organization) and Disable a selected repository for immutable releases in an organization (https://docs.github.com/rest/orgs/orgs#disable-a-selected-repository-for-immutable-releases-in-an-organization) endpoints.

        Required unless -Body is used

        Body property [ selected_repository_ids ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubOrganizationImmutableReleasesSettingsRepositories -Org 'github' -SelectedRepositoryIds 1, 2 -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/settings/immutable-releases/repositories

    .EXAMPLE
        Set-GitHubOrganizationImmutableReleasesSettingsRepositories -Org 'github' -Body @{ selected_repository_ids = 1, 2 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: orgs/set-immutable-releases-settings-repositories
        Category: orgs / orgs

    .LINK
        https://docs.github.com/rest/orgs/orgs?apiVersion=2026-03-10#set-selected-repositories-for-immutable-releases-enforcement
        https://celerium.github.io/Celerium.GitHub/site/Orgs/Set-GitHubOrganizationImmutableReleasesSettingsRepositories.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetOrganizationImmutableReleasesSettingsRepositories')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [long[]]$SelectedRepositoryIds,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ SelectedRepositoryIds = 'selected_repository_ids' }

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
            Path        = '/orgs/{org}/settings/immutable-releases/repositories'
            OperationId = 'orgs/set-immutable-releases-settings-repositories'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set selected repositories for immutable releases enforcement')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
