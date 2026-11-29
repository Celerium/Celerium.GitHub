function Set-GitHubCodespaceAccess {
<#
    .SYNOPSIS
        Manage access control for organization codespaces

    .DESCRIPTION
        The Set-GitHubCodespaceAccess cmdlet invokes the PUT method of the /orgs/{org}/codespaces/access endpoint (Manage access control for organization codespaces)

        Sets which users can access codespaces in an organization. This is synonymous with granting or revoking codespaces access permissions for users according to the visibility.
        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: PUT /orgs/{org}/codespaces/access
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER Visibility
        Which users can access codespaces in the organization. 'disabled' means that no users can access codespaces in the organization.

        Required unless -Body is used

        Allowed values:
        'disabled', 'selected_members', 'all_members', 'all_members_and_outside_collaborators'

    .PARAMETER SelectedUsernames
        The usernames of the organization members who should have access to codespaces in the organization. Required when 'visibility' is 'selected_members'. The provided list of usernames will replace any existing value.

        Body property [ selected_usernames ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubCodespaceAccess -Org 'github' -Visibility 'disabled' -Body @{ key = 'value' }

        Invokes PUT /orgs/{org}/codespaces/access

    .EXAMPLE
        Set-GitHubCodespaceAccess -Org 'github' -Body @{ visibility = 'disabled' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/set-codespaces-access
        Category: codespaces / organizations
        Deprecated: this endpoint is deprecated by GitHub
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#manage-access-control-for-organization-codespaces
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/Set-GitHubCodespaceAccess.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetCodespaceAccess')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('disabled', 'selected_members', 'all_members', 'all_members_and_outside_collaborators')]
        [string]$Visibility,

        [string[]]$SelectedUsernames,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        Write-Warning 'The PUT /orgs/{org}/codespaces/access endpoint is deprecated by GitHub'

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ Visibility = 'visibility'; SelectedUsernames = 'selected_usernames' }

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
            Path        = '/orgs/{org}/codespaces/access'
            OperationId = 'codespaces/set-codespaces-access'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Manage access control for organization codespaces')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
