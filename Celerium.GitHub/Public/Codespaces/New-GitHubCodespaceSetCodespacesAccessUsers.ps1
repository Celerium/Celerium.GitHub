function New-GitHubCodespaceSetCodespacesAccessUsers {
<#
    .SYNOPSIS
        Add users to Codespaces access for an organization

    .DESCRIPTION
        The New-GitHubCodespaceSetCodespacesAccessUsers cmdlet invokes the POST method of the /orgs/{org}/codespaces/access/selected_users endpoint (Add users to Codespaces access for an organization)

        Codespaces for the specified users will be billed to the organization.

        To use this endpoint, the access settings for the organization must be set to 'selected_members'.
        For information on how to change this setting, see "Manage access control for organization codespaces (https://docs.github.com/rest/codespaces/organizations#manage-access-control-for-organization-codespaces)."

        OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

        Endpoint: POST /orgs/{org}/codespaces/access/selected_users
        API version: 2026-03-10

    .PARAMETER Org
        The organization name. The name is not case sensitive.

        Path parameter [ org ]

    .PARAMETER SelectedUsernames
        The usernames of the organization members and outside collaborators whose codespaces should be billed to the organization.

        Required unless -Body is used

        Body property [ selected_usernames ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCodespaceSetCodespacesAccessUsers -Org 'github' -SelectedUsernames 'value1', 'value2' -Body @{ key = 'value' }

        Invokes POST /orgs/{org}/codespaces/access/selected_users

    .EXAMPLE
        New-GitHubCodespaceSetCodespacesAccessUsers -Org 'github' -Body @{ selected_usernames = 'value1', 'value2' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/set-codespaces-access-users
        Category: codespaces / organizations
        Deprecated: this endpoint is deprecated by GitHub
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/organizations?apiVersion=2026-03-10#add-users-to-codespaces-access-for-an-organization
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/New-GitHubCodespaceSetCodespacesAccessUsers.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCodespaceSetCodespacesAccessUsers')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Org,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateNotNullOrEmpty()]
        [string[]]$SelectedUsernames,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        Write-Warning 'The POST /orgs/{org}/codespaces/access/selected_users endpoint is deprecated by GitHub'

        $PathMap = @{ Org = 'org' }
        $BodyMap = @{ SelectedUsernames = 'selected_usernames' }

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
            Path        = '/orgs/{org}/codespaces/access/selected_users'
            OperationId = 'codespaces/set-codespaces-access-users'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Add users to Codespaces access for an organization')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
