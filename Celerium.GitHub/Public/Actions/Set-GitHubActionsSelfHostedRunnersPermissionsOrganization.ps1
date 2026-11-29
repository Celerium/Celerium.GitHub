function Set-GitHubActionsSelfHostedRunnersPermissionsOrganization {
<#
    .SYNOPSIS
        Set self-hosted runners settings for an organization

    .DESCRIPTION
        The Set-GitHubActionsSelfHostedRunnersPermissionsOrganization cmdlet invokes the PUT method of the /orgs/{org}/actions/permissions/self-hosted-runners endpoint (Set self-hosted runners settings for an organization)

        Sets the settings for self-hosted runners for an organization.

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope or the "Actions policies" fine-grained permission to use this endpoint.

        Endpoint: PUT /orgs/{org}/actions/permissions/self-hosted-runners
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER EnabledRepositories
        The policy that controls whether self-hosted runners can be used in the organization

        Required unless -Body is used

        Body property [ enabled_repositories ]

        Allowed values:
        'all', 'selected', 'none'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubActionsSelfHostedRunnersPermissionsOrganization -Org 'github' -EnabledRepositories 'all' -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/actions/permissions/self-hosted-runners

    .EXAMPLE
        Set-GitHubActionsSelfHostedRunnersPermissionsOrganization -Org 'github' -Body @{ enabled_repositories = 'all' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: actions/set-self-hosted-runners-permissions-organization
        Category: actions / permissions

    .LINK
        https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#set-self-hosted-runners-settings-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Actions/Set-GitHubActionsSelfHostedRunnersPermissionsOrganization.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetActionsSelfHostedRunnersPermissionsOrganization')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('all', 'selected', 'none')]
        [string]$EnabledRepositories,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ EnabledRepositories = 'enabled_repositories' }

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
            Path        = '/orgs/{org}/actions/permissions/self-hosted-runners'
            OperationId = 'actions/set-self-hosted-runners-permissions-organization'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set self-hosted runners settings for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
