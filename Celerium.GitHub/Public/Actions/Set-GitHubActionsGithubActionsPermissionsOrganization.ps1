function Set-GitHubActionsGithubActionsPermissionsOrganization {
<#
    .SYNOPSIS
        Set GitHub Actions permissions for an organization

    .DESCRIPTION
        The Set-GitHubActionsGithubActionsPermissionsOrganization cmdlet invokes the PUT method of the /orgs/{org}/actions/permissions endpoint (Set GitHub Actions permissions for an organization)

        Sets the GitHub Actions permissions policy for repositories and allowed actions and reusable workflows in an organization.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/actions/permissions
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER EnabledRepositories
        The policy that controls the repositories in the organization that are allowed to run GitHub Actions.

        Required unless -Body is used

        Body property [ enabled_repositories ]

        Allowed values:
        'all', 'none', 'selected'

    .PARAMETER AllowedActions
        The permissions policy that controls the actions and reusable workflows that are allowed to run.

        Body property [ allowed_actions ]

        Allowed values:
        'all', 'local_only', 'selected'

    .PARAMETER ShaPinningRequired
        Whether actions must be pinned to a full-length commit SHA.

        Body property [ sha_pinning_required ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsGithubActionsPermissionsOrganization -Org 'github' -EnabledRepositories 'all' -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/actions/permissions

    .EXAMPLE
        Set-GitHubActionsGithubActionsPermissionsOrganization -Org 'github' -Body @{ enabled_repositories = 'all' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/set-github-actions-permissions-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-github-actions-permissions-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsGithubActionsPermissionsOrganization.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsGithubActionsPermissionsOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('all', 'none', 'selected')]
        [string]$EnabledRepositories,

        [ValidateSet('all', 'local_only', 'selected')]
        [string]$AllowedActions,

        [switch]$ShaPinningRequired,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ EnabledRepositories = 'enabled_repositories'; AllowedActions = 'allowed_actions'; ShaPinningRequired = 'sha_pinning_required' }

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
            Path        = '/orgs/{org}/actions/permissions'
            OperationId = 'actions/set-github-actions-permissions-organization'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set GitHub Actions permissions for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
