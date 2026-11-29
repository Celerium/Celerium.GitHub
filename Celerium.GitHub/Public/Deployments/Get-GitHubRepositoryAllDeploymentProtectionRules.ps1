function Get-GitHubRepositoryAllDeploymentProtectionRules {
<#
    .SYNOPSIS
        Get all deployment protection rules for an environment

    .DESCRIPTION
        The Get-GitHubRepositoryAllDeploymentProtectionRules cmdlet invokes the GET method of the /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules endpoint (Get all deployment protection rules for an environment)

        Gets all custom deployment protection rules that are enabled for an environment. Anyone with read access to the repository can use this endpoint. For more information about environments, see "Using environments for deployment (https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment)."

        For more information about the app that is providing this custom deployment rule, see the documentation for the 'GET /apps/{app_slug}' endpoint (https://docs.github.com/rest/apps/apps#get-an-app).

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

        Endpoint: GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules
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

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryAllDeploymentProtectionRules -Owner 'octocat' -Repo 'Hello-World' -EnvironmentName '<environment_name>'

        Invokes GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/get-all-deployment-protection-rules
        Category: deployments / protection-rules

    .LINK
        https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#get-all-deployment-protection-rules-for-an-environment
        https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryAllDeploymentProtectionRules.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryAllDeploymentProtectionRules')]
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

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; EnvironmentName = 'environment_name' }

        $PathValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
        }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules'
            OperationId = 'repos/get-all-deployment-protection-rules'
            PathParameters = $PathValues
            PaginationProperty = 'custom_deployment_protection_rules'
        }
        foreach ($PassThrough in 'Accept') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
