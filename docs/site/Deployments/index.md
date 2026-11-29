---
title: Deployments
parent: Commands
has_children: true
nav_order: 26
---

# Deployments

{: .highlight }
21 commands (DELETE 4, GET 11, POST 4, PUT 2). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubRepositoryAllDeploymentProtectionRules](Get-GitHubRepositoryAllDeploymentProtectionRules.md) | Get-GHRepositoryAllDeploymentProtectionRules | GET | `/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules` | Get all deployment protection rules for an environment |
| [Get-GitHubRepositoryAllEnvironments](Get-GitHubRepositoryAllEnvironments.md) | Get-GHRepositoryAllEnvironments | GET | `/repos/{owner}/{repo}/environments` | List environments |
| [Get-GitHubRepositoryCustomDeploymentProtectionRule](Get-GitHubRepositoryCustomDeploymentProtectionRule.md) | Get-GHRepositoryCustomDeploymentProtectionRule | GET | `/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}` | Get a custom deployment protection rule |
| [Get-GitHubRepositoryCustomDeploymentRuleIntegrations](Get-GitHubRepositoryCustomDeploymentRuleIntegrations.md) | Get-GHRepositoryCustomDeploymentRuleIntegrations | GET | `/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/apps` | List custom deployment rule integrations available for an environment |
| [Get-GitHubRepositoryDeployment](Get-GitHubRepositoryDeployment.md) | Get-GHRepositoryDeployment | GET | `/repos/{owner}/{repo}/deployments/{deployment_id}` | Get a deployment |
| [Get-GitHubRepositoryDeploymentBranchPolicies](Get-GitHubRepositoryDeploymentBranchPolicies.md) | Get-GHRepositoryDeploymentBranchPolicies | GET | `/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies` | List deployment branch policies |
| [Get-GitHubRepositoryDeploymentBranchPolicy](Get-GitHubRepositoryDeploymentBranchPolicy.md) | Get-GHRepositoryDeploymentBranchPolicy | GET | `/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}` | Get a deployment branch policy |
| [Get-GitHubRepositoryDeploymentStatus](Get-GitHubRepositoryDeploymentStatus.md) | Get-GHRepositoryDeploymentStatus | GET | `/repos/{owner}/{repo}/deployments/{deployment_id}/statuses/{status_id}` | Get a deployment status |
| [Get-GitHubRepositoryDeploymentStatuses](Get-GitHubRepositoryDeploymentStatuses.md) | Get-GHRepositoryDeploymentStatuses | GET | `/repos/{owner}/{repo}/deployments/{deployment_id}/statuses` | List deployment statuses |
| [Get-GitHubRepositoryDeployments](Get-GitHubRepositoryDeployments.md) | Get-GHRepositoryDeployments | GET | `/repos/{owner}/{repo}/deployments` | List deployments |
| [Get-GitHubRepositoryEnvironment](Get-GitHubRepositoryEnvironment.md) | Get-GHRepositoryEnvironment | GET | `/repos/{owner}/{repo}/environments/{environment_name}` | Get an environment |
| [New-GitHubRepositoryDeployment](New-GitHubRepositoryDeployment.md) | Get-GHNewRepositoryDeployment | POST | `/repos/{owner}/{repo}/deployments` | Create a deployment |
| [New-GitHubRepositoryDeploymentBranchPolicy](New-GitHubRepositoryDeploymentBranchPolicy.md) | Get-GHNewRepositoryDeploymentBranchPolicy | POST | `/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies` | Create a deployment branch policy |
| [New-GitHubRepositoryDeploymentProtectionRule](New-GitHubRepositoryDeploymentProtectionRule.md) | Get-GHNewRepositoryDeploymentProtectionRule | POST | `/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules` | Create a custom deployment protection rule on an environment |
| [New-GitHubRepositoryDeploymentStatus](New-GitHubRepositoryDeploymentStatus.md) | Get-GHNewRepositoryDeploymentStatus | POST | `/repos/{owner}/{repo}/deployments/{deployment_id}/statuses` | Create a deployment status |
| [Remove-GitHubRepositoryAnEnvironment](Remove-GitHubRepositoryAnEnvironment.md) | Get-GHRemoveRepositoryAnEnvironment | DELETE | `/repos/{owner}/{repo}/environments/{environment_name}` | Delete an environment |
| [Remove-GitHubRepositoryDeployment](Remove-GitHubRepositoryDeployment.md) | Get-GHRemoveRepositoryDeployment | DELETE | `/repos/{owner}/{repo}/deployments/{deployment_id}` | Delete a deployment |
| [Remove-GitHubRepositoryDeploymentBranchPolicy](Remove-GitHubRepositoryDeploymentBranchPolicy.md) | Get-GHRemoveRepositoryDeploymentBranchPolicy | DELETE | `/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}` | Delete a deployment branch policy |
| [Remove-GitHubRepositoryDisableDeploymentProtectionRule](Remove-GitHubRepositoryDisableDeploymentProtectionRule.md) | Get-GHRemoveRepositoryDisableDeploymentProtectionRule | DELETE | `/repos/{owner}/{repo}/environments/{environment_name}/deployment_protection_rules/{protection_rule_id}` | Disable a custom protection rule for an environment |
| [Set-GitHubRepositoryDeploymentBranchPolicy](Set-GitHubRepositoryDeploymentBranchPolicy.md) | Get-GHSetRepositoryDeploymentBranchPolicy | PUT | `/repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies/{branch_policy_id}` | Update a deployment branch policy |
| [Set-GitHubRepositoryEnvironment](Set-GitHubRepositoryEnvironment.md) | Get-GHSetRepositoryEnvironment | PUT | `/repos/{owner}/{repo}/environments/{environment_name}` | Create or update an environment |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
