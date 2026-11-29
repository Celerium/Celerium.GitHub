---
title: Dependabot
parent: Commands
has_children: true
nav_order: 23
---

# Dependabot

{: .highlight }
27 commands (DELETE 3, GET 14, PATCH 3, PUT 7). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubDependabotAlert](Get-GitHubDependabotAlert.md) | Get-GHDependabotAlert | GET | `/repos/{owner}/{repo}/dependabot/alerts/{alert_number}` | Get a Dependabot alert |
| [Get-GitHubDependabotAlertsForEnterprise](Get-GitHubDependabotAlertsForEnterprise.md) | Get-GHDependabotAlertsForEnterprise | GET | `/enterprises/{enterprise}/dependabot/alerts` | List Dependabot alerts for an enterprise |
| [Get-GitHubDependabotAlertsForOrg](Get-GitHubDependabotAlertsForOrg.md) | Get-GHDependabotAlertsForOrg | GET | `/orgs/{org}/dependabot/alerts` | List Dependabot alerts for an organization |
| [Get-GitHubDependabotAlertsForRepo](Get-GitHubDependabotAlertsForRepo.md) | Get-GHDependabotAlertsForRepo | GET | `/repos/{owner}/{repo}/dependabot/alerts` | List Dependabot alerts for a repository |
| [Get-GitHubDependabotOrgPublicKey](Get-GitHubDependabotOrgPublicKey.md) | Get-GHDependabotOrgPublicKey | GET | `/orgs/{org}/dependabot/secrets/public-key` | Get an organization public key |
| [Get-GitHubDependabotOrgSecret](Get-GitHubDependabotOrgSecret.md) | Get-GHDependabotOrgSecret | GET | `/orgs/{org}/dependabot/secrets/{secret_name}` | Get an organization secret |
| [Get-GitHubDependabotOrgSecrets](Get-GitHubDependabotOrgSecrets.md) | Get-GHDependabotOrgSecrets | GET | `/orgs/{org}/dependabot/secrets` | List organization secrets |
| [Get-GitHubDependabotRepoPublicKey](Get-GitHubDependabotRepoPublicKey.md) | Get-GHDependabotRepoPublicKey | GET | `/repos/{owner}/{repo}/dependabot/secrets/public-key` | Get a repository public key |
| [Get-GitHubDependabotRepoSecret](Get-GitHubDependabotRepoSecret.md) | Get-GHDependabotRepoSecret | GET | `/repos/{owner}/{repo}/dependabot/secrets/{secret_name}` | Get a repository secret |
| [Get-GitHubDependabotRepoSecrets](Get-GitHubDependabotRepoSecrets.md) | Get-GHDependabotRepoSecrets | GET | `/repos/{owner}/{repo}/dependabot/secrets` | List repository secrets |
| [Get-GitHubDependabotRepositoryAccessForEnterprise](Get-GitHubDependabotRepositoryAccessForEnterprise.md) | Get-GHDependabotRepositoryAccessForEnterprise | GET | `/enterprises/{enterprise}/dependabot/repository-access` | Lists the repositories Dependabot can access in an enterprise |
| [Get-GitHubDependabotRepositoryAccessForOrg](Get-GitHubDependabotRepositoryAccessForOrg.md) | Get-GHDependabotRepositoryAccessForOrg | GET | `/orgs/{org}/dependabot/repository-access` | Lists the repositories Dependabot can access in an organization |
| [Get-GitHubDependabotRepositoryRunnerSettings](Get-GitHubDependabotRepositoryRunnerSettings.md) | Get-GHDependabotRepositoryRunnerSettings | GET | `/repos/{owner}/{repo}/dependabot/runner-settings` | Get repository Dependabot runner settings |
| [Get-GitHubDependabotSelectedReposForOrgSecret](Get-GitHubDependabotSelectedReposForOrgSecret.md) | Get-GHDependabotSelectedReposForOrgSecret | GET | `/orgs/{org}/dependabot/secrets/{secret_name}/repositories` | List selected repositories for an organization secret |
| [Remove-GitHubDependabotOrgSecret](Remove-GitHubDependabotOrgSecret.md) | Get-GHRemoveDependabotOrgSecret | DELETE | `/orgs/{org}/dependabot/secrets/{secret_name}` | Delete an organization secret |
| [Remove-GitHubDependabotRepoSecret](Remove-GitHubDependabotRepoSecret.md) | Get-GHRemoveDependabotRepoSecret | DELETE | `/repos/{owner}/{repo}/dependabot/secrets/{secret_name}` | Delete a repository secret |
| [Remove-GitHubDependabotSelectedRepoFromOrgSecret](Remove-GitHubDependabotSelectedRepoFromOrgSecret.md) | Get-GHRemoveDependabotSelectedRepoFromOrgSecret | DELETE | `/orgs/{org}/dependabot/secrets/{secret_name}/repositories/{repository_id}` | Remove selected repository from an organization secret |
| [Set-GitHubDependabotAddSelectedRepoToOrgSecret](Set-GitHubDependabotAddSelectedRepoToOrgSecret.md) | Get-GHSetDependabotAddSelectedRepoToOrgSecret | PUT | `/orgs/{org}/dependabot/secrets/{secret_name}/repositories/{repository_id}` | Add selected repository to an organization secret |
| [Set-GitHubDependabotAlert](Set-GitHubDependabotAlert.md) | Get-GHSetDependabotAlert | PATCH | `/repos/{owner}/{repo}/dependabot/alerts/{alert_number}` | Update a Dependabot alert |
| [Set-GitHubDependabotOrgSecret](Set-GitHubDependabotOrgSecret.md) | Get-GHSetDependabotOrgSecret | PUT | `/orgs/{org}/dependabot/secrets/{secret_name}` | Create or update an organization secret |
| [Set-GitHubDependabotRepoSecret](Set-GitHubDependabotRepoSecret.md) | Get-GHSetDependabotRepoSecret | PUT | `/repos/{owner}/{repo}/dependabot/secrets/{secret_name}` | Create or update a repository secret |
| [Set-GitHubDependabotRepositoryAccessDefaultLevel](Set-GitHubDependabotRepositoryAccessDefaultLevel.md) | Get-GHSetDependabotRepositoryAccessDefaultLevel | PUT | `/orgs/{org}/dependabot/repository-access/default-level` | Set the default repository access level for Dependabot |
| [Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise](Set-GitHubDependabotRepositoryAccessDefaultLevelForEnterprise.md) | Get-GHSetDependabotRepositoryAccessDefaultLevelForEnterprise | PUT | `/enterprises/{enterprise}/dependabot/repository-access/default-level` | Set the default repository access level for Dependabot in an enterprise |
| [Set-GitHubDependabotRepositoryAccessForEnterprise](Set-GitHubDependabotRepositoryAccessForEnterprise.md) | Get-GHSetDependabotRepositoryAccessForEnterprise | PATCH | `/enterprises/{enterprise}/dependabot/repository-access` | Updates Dependabot's repository access list for an enterprise |
| [Set-GitHubDependabotRepositoryAccessForOrg](Set-GitHubDependabotRepositoryAccessForOrg.md) | Get-GHSetDependabotRepositoryAccessForOrg | PATCH | `/orgs/{org}/dependabot/repository-access` | Updates Dependabot's repository access list for an organization |
| [Set-GitHubDependabotRepositoryRunnerSettings](Set-GitHubDependabotRepositoryRunnerSettings.md) | Get-GHSetDependabotRepositoryRunnerSettings | PUT | `/repos/{owner}/{repo}/dependabot/runner-settings` | Set repository Dependabot runner settings |
| [Set-GitHubDependabotSelectedReposForOrgSecret](Set-GitHubDependabotSelectedReposForOrgSecret.md) | Get-GHSetDependabotSelectedReposForOrgSecret | PUT | `/orgs/{org}/dependabot/secrets/{secret_name}/repositories` | Set selected repositories for an organization secret |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
