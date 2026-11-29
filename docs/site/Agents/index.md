---
title: Agents
parent: Commands
has_children: true
nav_order: 5
---

# Agents

{: .highlight }
30 commands (DELETE 6, GET 14, PATCH 2, POST 2, PUT 6). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubAgentOrgPublicKey](Get-GitHubAgentOrgPublicKey.md) | Get-GHAgentOrgPublicKey | GET | `/orgs/{org}/agents/secrets/public-key` | Get an organization public key |
| [Get-GitHubAgentOrgSecret](Get-GitHubAgentOrgSecret.md) | Get-GHAgentOrgSecret | GET | `/orgs/{org}/agents/secrets/{secret_name}` | Get an organization secret |
| [Get-GitHubAgentOrgSecrets](Get-GitHubAgentOrgSecrets.md) | Get-GHAgentOrgSecrets | GET | `/orgs/{org}/agents/secrets` | List organization secrets |
| [Get-GitHubAgentOrgVariable](Get-GitHubAgentOrgVariable.md) | Get-GHAgentOrgVariable | GET | `/orgs/{org}/agents/variables/{name}` | Get an organization variable |
| [Get-GitHubAgentOrgVariables](Get-GitHubAgentOrgVariables.md) | Get-GHAgentOrgVariables | GET | `/orgs/{org}/agents/variables` | List organization variables |
| [Get-GitHubAgentRepoOrganizationSecrets](Get-GitHubAgentRepoOrganizationSecrets.md) | Get-GHAgentRepoOrganizationSecrets | GET | `/repos/{owner}/{repo}/agents/organization-secrets` | List repository organization secrets |
| [Get-GitHubAgentRepoOrganizationVariables](Get-GitHubAgentRepoOrganizationVariables.md) | Get-GHAgentRepoOrganizationVariables | GET | `/repos/{owner}/{repo}/agents/organization-variables` | List repository organization variables |
| [Get-GitHubAgentRepoPublicKey](Get-GitHubAgentRepoPublicKey.md) | Get-GHAgentRepoPublicKey | GET | `/repos/{owner}/{repo}/agents/secrets/public-key` | Get a repository public key |
| [Get-GitHubAgentRepoSecret](Get-GitHubAgentRepoSecret.md) | Get-GHAgentRepoSecret | GET | `/repos/{owner}/{repo}/agents/secrets/{secret_name}` | Get a repository secret |
| [Get-GitHubAgentRepoSecrets](Get-GitHubAgentRepoSecrets.md) | Get-GHAgentRepoSecrets | GET | `/repos/{owner}/{repo}/agents/secrets` | List repository secrets |
| [Get-GitHubAgentRepoVariable](Get-GitHubAgentRepoVariable.md) | Get-GHAgentRepoVariable | GET | `/repos/{owner}/{repo}/agents/variables/{name}` | Get a repository variable |
| [Get-GitHubAgentRepoVariables](Get-GitHubAgentRepoVariables.md) | Get-GHAgentRepoVariables | GET | `/repos/{owner}/{repo}/agents/variables` | List repository variables |
| [Get-GitHubAgentSelectedReposForOrgSecret](Get-GitHubAgentSelectedReposForOrgSecret.md) | Get-GHAgentSelectedReposForOrgSecret | GET | `/orgs/{org}/agents/secrets/{secret_name}/repositories` | List selected repositories for an organization secret |
| [Get-GitHubAgentSelectedReposForOrgVariable](Get-GitHubAgentSelectedReposForOrgVariable.md) | Get-GHAgentSelectedReposForOrgVariable | GET | `/orgs/{org}/agents/variables/{name}/repositories` | List selected repositories for an organization variable |
| [New-GitHubAgentOrgVariable](New-GitHubAgentOrgVariable.md) | Get-GHNewAgentOrgVariable | POST | `/orgs/{org}/agents/variables` | Create an organization variable |
| [New-GitHubAgentRepoVariable](New-GitHubAgentRepoVariable.md) | Get-GHNewAgentRepoVariable | POST | `/repos/{owner}/{repo}/agents/variables` | Create a repository variable |
| [Remove-GitHubAgentOrgSecret](Remove-GitHubAgentOrgSecret.md) | Get-GHRemoveAgentOrgSecret | DELETE | `/orgs/{org}/agents/secrets/{secret_name}` | Delete an organization secret |
| [Remove-GitHubAgentOrgVariable](Remove-GitHubAgentOrgVariable.md) | Get-GHRemoveAgentOrgVariable | DELETE | `/orgs/{org}/agents/variables/{name}` | Delete an organization variable |
| [Remove-GitHubAgentRepoSecret](Remove-GitHubAgentRepoSecret.md) | Get-GHRemoveAgentRepoSecret | DELETE | `/repos/{owner}/{repo}/agents/secrets/{secret_name}` | Delete a repository secret |
| [Remove-GitHubAgentRepoVariable](Remove-GitHubAgentRepoVariable.md) | Get-GHRemoveAgentRepoVariable | DELETE | `/repos/{owner}/{repo}/agents/variables/{name}` | Delete a repository variable |
| [Remove-GitHubAgentSelectedRepoFromOrgSecret](Remove-GitHubAgentSelectedRepoFromOrgSecret.md) | Get-GHRemoveAgentSelectedRepoFromOrgSecret | DELETE | `/orgs/{org}/agents/secrets/{secret_name}/repositories/{repository_id}` | Remove selected repository from an organization secret |
| [Remove-GitHubAgentSelectedRepoFromOrgVariable](Remove-GitHubAgentSelectedRepoFromOrgVariable.md) | Get-GHRemoveAgentSelectedRepoFromOrgVariable | DELETE | `/orgs/{org}/agents/variables/{name}/repositories/{repository_id}` | Remove selected repository from an organization variable |
| [Set-GitHubAgentAddSelectedRepoToOrgSecret](Set-GitHubAgentAddSelectedRepoToOrgSecret.md) | Get-GHSetAgentAddSelectedRepoToOrgSecret | PUT | `/orgs/{org}/agents/secrets/{secret_name}/repositories/{repository_id}` | Add selected repository to an organization secret |
| [Set-GitHubAgentAddSelectedRepoToOrgVariable](Set-GitHubAgentAddSelectedRepoToOrgVariable.md) | Get-GHSetAgentAddSelectedRepoToOrgVariable | PUT | `/orgs/{org}/agents/variables/{name}/repositories/{repository_id}` | Add selected repository to an organization variable |
| [Set-GitHubAgentOrgSecret](Set-GitHubAgentOrgSecret.md) | Get-GHSetAgentOrgSecret | PUT | `/orgs/{org}/agents/secrets/{secret_name}` | Create or update an organization secret |
| [Set-GitHubAgentOrgVariable](Set-GitHubAgentOrgVariable.md) | Get-GHSetAgentOrgVariable | PATCH | `/orgs/{org}/agents/variables/{name}` | Update an organization variable |
| [Set-GitHubAgentRepoSecret](Set-GitHubAgentRepoSecret.md) | Get-GHSetAgentRepoSecret | PUT | `/repos/{owner}/{repo}/agents/secrets/{secret_name}` | Create or update a repository secret |
| [Set-GitHubAgentRepoVariable](Set-GitHubAgentRepoVariable.md) | Get-GHSetAgentRepoVariable | PATCH | `/repos/{owner}/{repo}/agents/variables/{name}` | Update a repository variable |
| [Set-GitHubAgentSelectedReposForOrgSecret](Set-GitHubAgentSelectedReposForOrgSecret.md) | Get-GHSetAgentSelectedReposForOrgSecret | PUT | `/orgs/{org}/agents/secrets/{secret_name}/repositories` | Set selected repositories for an organization secret |
| [Set-GitHubAgentSelectedReposForOrgVariable](Set-GitHubAgentSelectedReposForOrgVariable.md) | Get-GHSetAgentSelectedReposForOrgVariable | PUT | `/orgs/{org}/agents/variables/{name}/repositories` | Set selected repositories for an organization variable |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
