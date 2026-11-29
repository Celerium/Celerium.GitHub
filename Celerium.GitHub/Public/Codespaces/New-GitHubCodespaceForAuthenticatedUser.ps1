function New-GitHubCodespaceForAuthenticatedUser {
<#
    .SYNOPSIS
        Create a codespace for the authenticated user

    .DESCRIPTION
        The New-GitHubCodespaceForAuthenticatedUser cmdlet invokes the POST method of the /user/codespaces endpoint (Create a codespace for the authenticated user)

        Creates a new codespace, owned by the authenticated user.

        This endpoint requires either a 'repository_id' OR a 'pull_request' but not both.

        OAuth app tokens and personal access tokens (classic) need the 'codespace' scope to use this endpoint.

        Endpoint: POST /user/codespaces
        API version: 2026-03-10

    .PARAMETER RepositoryId
        Repository id for this codespace

        Body property [ repository_id ]

    .PARAMETER Ref
        Git ref (typically a branch name) for this codespace

    .PARAMETER Location
        The requested location for a new codespace. Best efforts are made to respect this upon creation. Assigned by IP if not provided.

    .PARAMETER Geo
        The geographic area for this codespace. If not specified, the value is assigned by IP. This property replaces 'location', which is closing down.

        Allowed values:
        'EuropeWest', 'SoutheastAsia', 'UsEast', 'UsWest'

    .PARAMETER ClientIp
        IP for location auto-detection when proxying a request

        Body property [ client_ip ]

    .PARAMETER Machine
        Machine type to use for this codespace

    .PARAMETER DevcontainerPath
        Path to devcontainer.json config to use for this codespace

        Body property [ devcontainer_path ]

    .PARAMETER MultiRepoPermissionsOptOut
        Whether to authorize requested permissions from devcontainer.json

        Body property [ multi_repo_permissions_opt_out ]

    .PARAMETER WorkingDirectory
        Working directory for this codespace

        Body property [ working_directory ]

    .PARAMETER IdleTimeoutMinutes
        Time in minutes before codespace stops from inactivity

        Body property [ idle_timeout_minutes ]

    .PARAMETER DisplayName
        Display name for this codespace

        Body property [ display_name ]

    .PARAMETER RetentionPeriodMinutes
        Duration in minutes after codespace has gone idle in which it will be deleted. Must be integer minutes between 0 and 43200 (30 days).

        Body property [ retention_period_minutes ]

    .PARAMETER PullRequest
        Pull request number for this codespace

        Body property [ pull_request ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubCodespaceForAuthenticatedUser

        Invokes POST /user/codespaces

    .EXAMPLE
        New-GitHubCodespaceForAuthenticatedUser -Body @{ repository_id = 1 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: codespaces/create-for-authenticated-user
        Category: codespaces / codespaces
        Not enabled for GitHub Apps

    .LINK
        https://docs.github.com/rest/codespaces/codespaces?apiVersion=2026-03-10#create-a-codespace-for-the-authenticated-user
        https://celerium.github.io/Celerium.GitHub/site/Codespaces/New-GitHubCodespaceForAuthenticatedUser.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewCodespaceForAuthenticatedUser')]
    param (
        [long]$RepositoryId,

        [string]$Ref,

        [string]$Location,

        [ValidateSet('EuropeWest', 'SoutheastAsia', 'UsEast', 'UsWest')]
        [string]$Geo,

        [string]$ClientIp,

        [string]$Machine,

        [string]$DevcontainerPath,

        [switch]$MultiRepoPermissionsOptOut,

        [string]$WorkingDirectory,

        [long]$IdleTimeoutMinutes,

        [string]$DisplayName,

        [long]$RetentionPeriodMinutes,

        [object]$PullRequest,

        [object]$Body,

        [string]$Accept
    )

    process {

        $BodyMap = @{ RepositoryId = 'repository_id'; Ref = 'ref'; Location = 'location'; Geo = 'geo'; ClientIp = 'client_ip'; Machine = 'machine'; DevcontainerPath = 'devcontainer_path'; MultiRepoPermissionsOptOut = 'multi_repo_permissions_opt_out'; WorkingDirectory = 'working_directory'; IdleTimeoutMinutes = 'idle_timeout_minutes'; DisplayName = 'display_name'; RetentionPeriodMinutes = 'retention_period_minutes'; PullRequest = 'pull_request' }

        $BodyValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($BodyMap.ContainsKey($BoundName)) { $BodyValues[$BodyMap[$BoundName]] = $BoundValue }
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
            Path        = '/user/codespaces'
            OperationId = 'codespaces/create-for-authenticated-user'
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a codespace for the authenticated user')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
