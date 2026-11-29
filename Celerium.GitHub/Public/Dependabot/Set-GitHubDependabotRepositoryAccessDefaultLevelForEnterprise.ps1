function Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise {
<#
    .SYNOPSIS
        Set the default repository access level for Dependabot in an enterprise

    .DESCRIPTION
        The Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise cmdlet invokes the PUT method of the /enterprises/{enterprise}/dependabot/repository-access/default-level endpoint (Set the default repository access level for Dependabot in an enterprise)

        Sets the default level of repository access Dependabot will have while performing an update across organizations in the enterprise. Available values are:
        - 'public' - Dependabot will only have access to public repositories, unless access is explicitly granted to non-public repositories.
        - 'internal' - Dependabot will only have access to public and internal repositories, unless access is explicitly granted to private repositories.

        The authenticated user must be an enterprise owner to use this endpoint.

        Endpoint: PUT /enterprises/{enterprise}/dependabot/repository-access/default-level
        API version: 2026-03-10

    .PARAMETER Enterprise
        The slug version of the enterprise name.

        Path parameter [ enterprise ]

    .PARAMETER DefaultLevel
        The default repository access level for Dependabot updates.

        Required unless -Body is used

        Body property [ default_level ]

        Allowed values:
        'public', 'internal'

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise -Enterprise '<enterprise>' -DefaultLevel 'public' -Body @{ key = 'value' }

        Invokes PUT /enterprises/{enterprise}/dependabot/repository-access/default-level

    .EXAMPLE
        Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise -Enterprise '<enterprise>' -Body @{ default_level = 'public' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: dependabot/set-repository-access-default-level-for-enterprise
        Category: dependabot / repository-access
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/dependabot/repository-access?apiVersion=2026-03-10#set-the-default-repository-access-level-for-dependabot-in-an-enterprise
        https://celerium.github.io/Celerium.GitHub/site/Dependabot/Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetDependabotRepositoryAccessDefaultLevelForEnterprise')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Enterprise,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('public', 'internal')]
        [string]$DefaultLevel,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Enterprise = 'enterprise' }
        $BodyMap = @{ DefaultLevel = 'default_level' }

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
            Path        = '/enterprises/{enterprise}/dependabot/repository-access/default-level'
            OperationId = 'dependabot/set-repository-access-default-level-for-enterprise'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Set the default repository access level for Dependabot in an enterprise')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
