function Get-GitHubRepositoryCustomDeploymentRuleIntegrations {
<#
    .SYNOPSIS
        List custom deployment rule integrations available for an environment

    .DESCRIPTION
        The Get-GitHubRepositoryCustomDeploymentRuleIntegrations cmdlet invokes the GET method of the /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/apps endpoint (List custom deployment rule integrations available for an environment)

        Gets all custom deployment protection rule integrations that are available for an environment.

        The authenticated user must have admin or owner permissions to the repository to use this endpoint.

        For more information about environments, see "Using environments for deployment (https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment)."

        For more information about the app that is providing this custom deployment rule, see "GET an app (https://docs.github.com/rest/apps/apps#get-an-app)".

        OAuth app tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint with a private repository.

        Endpoint: GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/apps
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

    .PARAMETER Page
        The page number of the results to fetch. For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ page ]

        Default value: 1

    .PARAMETER PerPage
        The number of results per page (max 100). For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

        Query parameter [ per_page ]

        Default value: 30

    .PARAMETER AllResults
        Follows the pagination links & returns the items of every page. 100 items are requested per page unless the per page parameter is used

    .PARAMETER Accept
        The Accept header (media type) of the request
        Default value: application/vnd.github+json

    .EXAMPLE
        Get-GitHubRepositoryCustomDeploymentRuleIntegrations -Owner 'octocat' -Repo 'Hello-World' -EnvironmentName '<environment_name>'

        Invokes GET /repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/apps

    .EXAMPLE
        Get-GitHubRepositoryCustomDeploymentRuleIntegrations -Owner 'octocat' -Repo 'Hello-World' -EnvironmentName '<environment_name>' -AllResults

        Returns the items of every page

    .INPUTS
        Objects with properties named like the path parameters can be piped to this function

    .OUTPUTS
        The response of the GitHub API (objects, text, or a boolean / file info for check & download operations)

    .NOTES
        OperationId: repos/list-custom-deployment-rule-integrations
        Category: deployments / protection-rules

    .LINK
        https://docs.github.com/rest/deployments/protection-rules?apiVersion=2026-03-10#list-custom-deployment-rule-integrations-available-for-an-environment
        https://celerium.github.io/Celerium.GitHub/site/Deployments/Get-GitHubRepositoryCustomDeploymentRuleIntegrations.html
#>

    [CmdletBinding(PositionalBinding = $false)]
    [Alias('Get-GHRepositoryCustomDeploymentRuleIntegrations')]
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

        [long]$Page,

        [long]$PerPage,

        [switch]$AllResults,

        [string]$Accept
    )

    process {

        $PathMap = @{ Owner = 'owner'; Repo = 'repo'; EnvironmentName = 'environment_name' }
        $QueryMap = @{ Page = 'page'; PerPage = 'per_page' }

        $PathValues = @{}
        $QueryValues = @{}
        foreach ($BoundName in $PSBoundParameters.Keys) {
            $BoundValue = $PSBoundParameters[$BoundName]
            if ($BoundValue -is [switch]) { $BoundValue = $BoundValue.IsPresent }
            if ($PathMap.ContainsKey($BoundName)) { $PathValues[$PathMap[$BoundName]] = $BoundValue }
            elseif ($QueryMap.ContainsKey($BoundName)) { $QueryValues[$QueryMap[$BoundName]] = $BoundValue }
        }

        if ($AllResults -and -not $PSBoundParameters.ContainsKey('PerPage')) { $QueryValues['per_page'] = 100 }

        $RequestParameters = @{
            Method      = 'GET'
            Path        = '/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/apps'
            OperationId = 'repos/list-custom-deployment-rule-integrations'
            PathParameters = $PathValues
            PaginationProperty = 'available_custom_deployment_protection_rule_integrations'
        }
        if ($QueryValues.Count) { $RequestParameters['Query'] = $QueryValues }
        foreach ($PassThrough in 'Accept', 'AllResults') { if ($PSBoundParameters.ContainsKey($PassThrough)) { $RequestParameters[$PassThrough] = $PSBoundParameters[$PassThrough] } }

        try { Invoke-GitHubRequest @RequestParameters } catch { $PSCmdlet.WriteError($_) }

    }
}
