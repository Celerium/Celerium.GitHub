function New-GitHubRepositoryDeploymentStatus {
<#
    .SYNOPSIS
        Create a deployment status

    .DESCRIPTION
        The New-GitHubRepositoryDeploymentStatus cmdlet invokes the POST method of the /repos/{owner}/{repo}/deployments/{deployment_id}/statuses endpoint (Create a deployment status)

        Users with 'push' access can create deployment statuses for a given deployment.

        OAuth app tokens and personal access tokens (classic) need the 'repo_deployment' scope to use this endpoint.

        Endpoint: POST /repos/{owner}/{repo}/deployments/{deployment_id}/statuses
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER DeploymentId
        deployment_id parameter

        Path parameter [ deployment_id ]

    .PARAMETER State
        The state of the status. When you set a transient deployment to 'inactive', the deployment will be shown as 'destroyed' in GitHub.

        Required unless -Body is used

        Allowed values:
        'error', 'failure', 'inactive', 'in_progress', 'queued', 'pending', 'success'

    .PARAMETER TargetUrl
        The target URL to associate with this status. This URL should contain output to keep the user updated while the task is running or serve as historical information for what happened in the deployment.
        [!NOTE]
        It's recommended to use the 'log_url' parameter, which replaces 'target_url'.

        Body property [ target_url ]

    .PARAMETER LogUrl
        The full URL of the deployment's output. This parameter replaces 'target_url'. We will continue to accept 'target_url' to support legacy uses, but we recommend replacing 'target_url' with 'log_url'. Setting 'log_url' will automatically set 'target_url' to the same value. Default: '""'

        Body property [ log_url ]

    .PARAMETER Description
        A short description of the status. The maximum description length is 140 characters.

    .PARAMETER Environment
        Name for the target deployment environment, which can be changed when setting a deploy status. For example, 'production', 'staging', or 'qa'. If not defined, the environment of the previous status on the deployment will be used, if it exists. Otherwise, the environment of the deployment will be used.

    .PARAMETER EnvironmentUrl
        Sets the URL for accessing your environment. Default: '""'

        Body property [ environment_url ]

    .PARAMETER AutoInactive
        Adds a new 'inactive' status to all prior non-transient, non-production environment deployments with the same repository and 'environment' name as the created status's deployment. An 'inactive' status is only added to deployments that had a 'success' state. Default: 'true'

        Body property [ auto_inactive ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        New-GitHubRepositoryDeploymentStatus -Owner 'octocat' -Repo 'Hello-World' -DeploymentId 1 -State 'error' -Body @{ key = 'value' }

        Invokes POST /repos/{owner}/{repo}/deployments/{deployment_id}/statuses

    .EXAMPLE
        New-GitHubRepositoryDeploymentStatus -Owner 'octocat' -Repo 'Hello-World' -DeploymentId 1 -Body @{ state = 'error' }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/create-deployment-status
        Category: deployments / statuses

    .LINK
        https://docs.github.com/rest/deployments/statuses?apiVersion=2026-03-10#create-a-deployment-status
        https://celerium.github.io/Celerium.GitHub/site/Deployments/New-GitHubRepositoryDeploymentStatus.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHNewRepositoryDeploymentStatus')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [long]$DeploymentId,

        [Parameter(Mandatory, ParameterSetName = 'Default')]
        [Parameter(ParameterSetName = 'Body')]
        [ValidateSet('error', 'failure', 'inactive', 'in_progress', 'queued', 'pending', 'success')]
        [string]$State,

        [string]$TargetUrl,

        [string]$LogUrl,

        [string]$Description,

        [string]$Environment,

        [string]$EnvironmentUrl,

        [switch]$AutoInactive,

        [Parameter(Mandatory, ParameterSetName = 'Body')]
        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; DeploymentId = 'deployment_id' }
        $BodyMap = @{ State = 'state'; TargetUrl = 'target_url'; LogUrl = 'log_url'; Description = 'description'; Environment = 'environment'; EnvironmentUrl = 'environment_url'; AutoInactive = 'auto_inactive' }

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
            Path        = '/repos/{owner}/{repo}/deployments/{deployment_id}/statuses'
            OperationId = 'repos/create-deployment-status'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'POST Create a deployment status')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
