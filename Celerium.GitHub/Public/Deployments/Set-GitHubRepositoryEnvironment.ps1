function Set-GitHubRepositoryEnvironment {
<#
    .SYNOPSIS
        Create or update an environment

    .DESCRIPTION
        The Set-GitHubRepositoryEnvironment cmdlet invokes the PUT method of the /repos/{owner}/{repo}/environments/{environment_name} endpoint (Create or update an environment)

        Create or update an environment with protection rules, such as required reviewers. For more information about environment protection rules, see "Environments (/actions/reference/environments#environment-protection-rules)."
        [!NOTE]
        To create or update name patterns that branches must match in order to deploy to this environment, see "Deployment branch policies (/rest/deployments/branch-policies)."
        [!NOTE]
        To create or update secrets for an environment, see "GitHub Actions secrets (/rest/actions/secrets)."

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

        Endpoint: PUT /repos/{owner}/{repo}/environments/{environment_name}
        API version: 2026-03-10

    .PARAMETER Owner
        The account owner of the repository. The name is not case sensitive.

        Path parameter [ owner ]

    .PARAMETER Repo
        The name of the repository without the '.git' extension. The name is not case sensitive.

        Path parameter [ repo ]

    .PARAMETER EnvironmentName
        The name of the environment. The name must be URL encoded. For example, any slashes in the name must be replaced with '%2F'.

        Path parameter [ environment_name ]

    .PARAMETER WaitTimer
        The amount of time to delay a job after the job is initially triggered. The time (in minutes) must be an integer between 0 and 43,200 (30 days).

        Body property [ wait_timer ]

    .PARAMETER PreventSelfReview
        Whether or not a user who created the job is prevented from approving their own job.

        Body property [ prevent_self_review ]

    .PARAMETER Reviewers
        The people or teams that may review jobs that reference the environment. You can list up to six users or teams as reviewers. The reviewers must have at least read access to the repository. Only one of the required reviewers needs to approve the job for it to proceed.

    .PARAMETER DeploymentBranchPolicy
        The type of deployment branch policy for this environment. To allow all branches to deploy, set to 'null'.

        Body property [ deployment_branch_policy ]

    .PARAMETER Body
        The whole request body as a hashtable or object. Keys that are also available as parameters are overwritten by the parameter values

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Set-GitHubRepositoryEnvironment -Owner 'octocat' -Repo 'Hello-World' -EnvironmentName '<environment_name>'

        Invokes PUT /repos/{owner}/{repo}/environments/{environment_name}

    .EXAMPLE
        Set-GitHubRepositoryEnvironment -Owner 'octocat' -Repo 'Hello-World' -EnvironmentName '<environment_name>' -Body @{ wait_timer = 30 }

        Sends the request body from a hashtable, parameters override the keys of -Body

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/create-or-update-environment
        Category: deployments / environments

    .LINK
        https://docs.github.com/rest/deployments/environments?apiVersion=2026-03-10#create-or-update-an-environment
        https://celerium.github.io/Celerium.GitHub/site/Deployments/Set-GitHubRepositoryEnvironment.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium', PositionalBinding = $false)]
    [Alias('Get-GHSetRepositoryEnvironment')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Owner,

        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$Repo,

        [Parameter(Mandatory, Position = 2, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$EnvironmentName,

        [long]$WaitTimer,

        [switch]$PreventSelfReview,

        [object[]]$Reviewers,

        [object]$DeploymentBranchPolicy,

        [object]$Body,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; EnvironmentName = 'environment_name' }
        $BodyMap = @{ WaitTimer = 'wait_timer'; PreventSelfReview = 'prevent_self_review'; Reviewers = 'reviewers'; DeploymentBranchPolicy = 'deployment_branch_policy' }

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
            Path        = '/repos/{owner}/{repo}/environments/{environment_name}'
            OperationId = 'repos/create-or-update-environment'
            PathParameters = $PathValues
        }
        if ($null -ne $RequestBody) { $RequestParameters['Body'] = $RequestBody }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        $RequestTarget = $RequestParameters.Path
        foreach ($PathKey in $PathValues.Keys) { $RequestTarget = $RequestTarget.Replace("{$PathKey}", [string]$PathValues[$PathKey]) }

        if ($PSCmdlet.ShouldProcess($RequestTarget, 'PUT Create or update an environment')) {
            try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }
        }

    }
}
