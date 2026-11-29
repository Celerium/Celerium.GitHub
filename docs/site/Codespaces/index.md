---
title: Codespaces
parent: Commands
has_children: true
nav_order: 16
---

# Codespaces

{: .highlight }
48 commands (DELETE 8, GET 22, PATCH 1, POST 9, PUT 8). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubCodespaceCheckPermissionsForDevcontainer](Get-GitHubCodespaceCheckPermissionsForDevcontainer.md) | Get-GHCodespaceCheckPermissionsForDevcontainer | GET | `/repos/{owner}/{repo}/codespaces/permissions_check` | Check if permissions defined by a devcontainer have been accepted by the authenticated user |
| [Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser](Get-GitHubCodespaceDevcontainersInRepositoryForAuthenticatedUser.md) | Get-GHCodespaceDevcontainersInRepositoryForAuthenticatedUser | GET | `/repos/{owner}/{repo}/codespaces/devcontainers` | List devcontainer configurations in a repository for the authenticated user |
| [Get-GitHubCodespaceExportDetailsForAuthenticatedUser](Get-GitHubCodespaceExportDetailsForAuthenticatedUser.md) | Get-GHCodespaceExportDetailsForAuthenticatedUser | GET | `/user/codespaces/{codespace_name}/exports/{export_id}` | Get details about a codespace export |
| [Get-GitHubCodespaceForAuthenticatedUser](Get-GitHubCodespaceForAuthenticatedUser.md) | Get-GHCodespaceForAuthenticatedUser | GET | `/user/codespaces/{codespace_name}` | Get a codespace for the authenticated user |
| [Get-GitHubCodespaceForAuthenticatedUserList](Get-GitHubCodespaceForAuthenticatedUserList.md) | Get-GHCodespaceForAuthenticatedUserList | GET | `/user/codespaces` | List codespaces for the authenticated user |
| [Get-GitHubCodespaceForUserInOrg](Get-GitHubCodespaceForUserInOrg.md) | Get-GHCodespaceForUserInOrg | GET | `/orgs/{org}/members/{username}/codespaces` | List codespaces for a user in organization |
| [Get-GitHubCodespaceInOrganization](Get-GitHubCodespaceInOrganization.md) | Get-GHCodespaceInOrganization | GET | `/orgs/{org}/codespaces` | List codespaces for the organization |
| [Get-GitHubCodespaceInRepositoryForAuthenticatedUser](Get-GitHubCodespaceInRepositoryForAuthenticatedUser.md) | Get-GHCodespaceInRepositoryForAuthenticatedUser | GET | `/repos/{owner}/{repo}/codespaces` | List codespaces in a repository for the authenticated user |
| [Get-GitHubCodespaceMachinesForAuthenticatedUser](Get-GitHubCodespaceMachinesForAuthenticatedUser.md) | Get-GHCodespaceMachinesForAuthenticatedUser | GET | `/user/codespaces/{codespace_name}/machines` | List machine types for a codespace |
| [Get-GitHubCodespaceOrgPublicKey](Get-GitHubCodespaceOrgPublicKey.md) | Get-GHCodespaceOrgPublicKey | GET | `/orgs/{org}/codespaces/secrets/public-key` | Get an organization public key |
| [Get-GitHubCodespaceOrgSecret](Get-GitHubCodespaceOrgSecret.md) | Get-GHCodespaceOrgSecret | GET | `/orgs/{org}/codespaces/secrets/{secret_name}` | Get an organization secret |
| [Get-GitHubCodespaceOrgSecrets](Get-GitHubCodespaceOrgSecrets.md) | Get-GHCodespaceOrgSecrets | GET | `/orgs/{org}/codespaces/secrets` | List organization secrets |
| [Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser](Get-GitHubCodespacePreFlightWithRepoForAuthenticatedUser.md) | Get-GHCodespacePreFlightWithRepoForAuthenticatedUser | GET | `/repos/{owner}/{repo}/codespaces/new` | Get default attributes for a codespace |
| [Get-GitHubCodespacePublicKeyForAuthenticatedUser](Get-GitHubCodespacePublicKeyForAuthenticatedUser.md) | Get-GHCodespacePublicKeyForAuthenticatedUser | GET | `/user/codespaces/secrets/public-key` | Get public key for the authenticated user |
| [Get-GitHubCodespaceRepoMachinesForAuthenticatedUser](Get-GitHubCodespaceRepoMachinesForAuthenticatedUser.md) | Get-GHCodespaceRepoMachinesForAuthenticatedUser | GET | `/repos/{owner}/{repo}/codespaces/machines` | List available machine types for a repository |
| [Get-GitHubCodespaceRepoPublicKey](Get-GitHubCodespaceRepoPublicKey.md) | Get-GHCodespaceRepoPublicKey | GET | `/repos/{owner}/{repo}/codespaces/secrets/public-key` | Get a repository public key |
| [Get-GitHubCodespaceRepoSecret](Get-GitHubCodespaceRepoSecret.md) | Get-GHCodespaceRepoSecret | GET | `/repos/{owner}/{repo}/codespaces/secrets/{secret_name}` | Get a repository secret |
| [Get-GitHubCodespaceRepoSecrets](Get-GitHubCodespaceRepoSecrets.md) | Get-GHCodespaceRepoSecrets | GET | `/repos/{owner}/{repo}/codespaces/secrets` | List repository secrets |
| [Get-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser](Get-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser.md) | Get-GHCodespaceRepositoriesForSecretForAuthenticatedUser | GET | `/user/codespaces/secrets/{secret_name}/repositories` | List selected repositories for a user secret |
| [Get-GitHubCodespaceSecretForAuthenticatedUser](Get-GitHubCodespaceSecretForAuthenticatedUser.md) | Get-GHCodespaceSecretForAuthenticatedUser | GET | `/user/codespaces/secrets/{secret_name}` | Get a secret for the authenticated user |
| [Get-GitHubCodespaceSecretsForAuthenticatedUser](Get-GitHubCodespaceSecretsForAuthenticatedUser.md) | Get-GHCodespaceSecretsForAuthenticatedUser | GET | `/user/codespaces/secrets` | List secrets for the authenticated user |
| [Get-GitHubCodespaceSelectedReposForOrgSecret](Get-GitHubCodespaceSelectedReposForOrgSecret.md) | Get-GHCodespaceSelectedReposForOrgSecret | GET | `/orgs/{org}/codespaces/secrets/{secret_name}/repositories` | List selected repositories for an organization secret |
| [New-GitHubCodespaceExportForAuthenticatedUser](New-GitHubCodespaceExportForAuthenticatedUser.md) | Get-GHNewCodespaceExportForAuthenticatedUser | POST | `/user/codespaces/{codespace_name}/exports` | Export a codespace for the authenticated user |
| [New-GitHubCodespaceForAuthenticatedUser](New-GitHubCodespaceForAuthenticatedUser.md) | Get-GHNewCodespaceForAuthenticatedUser | POST | `/user/codespaces` | Create a codespace for the authenticated user |
| [New-GitHubCodespacePublishForAuthenticatedUser](New-GitHubCodespacePublishForAuthenticatedUser.md) | Get-GHNewCodespacePublishForAuthenticatedUser | POST | `/user/codespaces/{codespace_name}/publish` | Create a repository from an unpublished codespace |
| [New-GitHubCodespaceSetCodespacesAccessUsers](New-GitHubCodespaceSetCodespacesAccessUsers.md) | Get-GHNewCodespaceSetCodespacesAccessUsers | POST | `/orgs/{org}/codespaces/access/selected_users` | Add users to Codespaces access for an organization |
| [New-GitHubCodespaceStartForAuthenticatedUser](New-GitHubCodespaceStartForAuthenticatedUser.md) | Get-GHNewCodespaceStartForAuthenticatedUser | POST | `/user/codespaces/{codespace_name}/start` | Start a codespace for the authenticated user |
| [New-GitHubCodespaceStopForAuthenticatedUser](New-GitHubCodespaceStopForAuthenticatedUser.md) | Get-GHNewCodespaceStopForAuthenticatedUser | POST | `/user/codespaces/{codespace_name}/stop` | Stop a codespace for the authenticated user |
| [New-GitHubCodespaceStopInOrganization](New-GitHubCodespaceStopInOrganization.md) | Get-GHNewCodespaceStopInOrganization | POST | `/orgs/{org}/members/{username}/codespaces/{codespace_name}/stop` | Stop a codespace for an organization user |
| [New-GitHubCodespaceWithPrForAuthenticatedUser](New-GitHubCodespaceWithPrForAuthenticatedUser.md) | Get-GHNewCodespaceWithPrForAuthenticatedUser | POST | `/repos/{owner}/{repo}/pulls/{pull_number}/codespaces` | Create a codespace from a pull request |
| [New-GitHubCodespaceWithRepoForAuthenticatedUser](New-GitHubCodespaceWithRepoForAuthenticatedUser.md) | Get-GHNewCodespaceWithRepoForAuthenticatedUser | POST | `/repos/{owner}/{repo}/codespaces` | Create a codespace in a repository |
| [Remove-GitHubCodespaceAccessUsers](Remove-GitHubCodespaceAccessUsers.md) | Get-GHRemoveCodespaceAccessUsers | DELETE | `/orgs/{org}/codespaces/access/selected_users` | Remove users from Codespaces access for an organization |
| [Remove-GitHubCodespaceForAuthenticatedUser](Remove-GitHubCodespaceForAuthenticatedUser.md) | Get-GHRemoveCodespaceForAuthenticatedUser | DELETE | `/user/codespaces/{codespace_name}` | Delete a codespace for the authenticated user |
| [Remove-GitHubCodespaceFromOrganization](Remove-GitHubCodespaceFromOrganization.md) | Get-GHRemoveCodespaceFromOrganization | DELETE | `/orgs/{org}/members/{username}/codespaces/{codespace_name}` | Delete a codespace from the organization |
| [Remove-GitHubCodespaceOrgSecret](Remove-GitHubCodespaceOrgSecret.md) | Get-GHRemoveCodespaceOrgSecret | DELETE | `/orgs/{org}/codespaces/secrets/{secret_name}` | Delete an organization secret |
| [Remove-GitHubCodespaceRepoSecret](Remove-GitHubCodespaceRepoSecret.md) | Get-GHRemoveCodespaceRepoSecret | DELETE | `/repos/{owner}/{repo}/codespaces/secrets/{secret_name}` | Delete a repository secret |
| [Remove-GitHubCodespaceRepositoryForSecretForAuthenticatedUser](Remove-GitHubCodespaceRepositoryForSecretForAuthenticatedUser.md) | Get-GHRemoveCodespaceRepositoryForSecretForAuthenticatedUser | DELETE | `/user/codespaces/secrets/{secret_name}/repositories/{repository_id}` | Remove a selected repository from a user secret |
| [Remove-GitHubCodespaceSecretForAuthenticatedUser](Remove-GitHubCodespaceSecretForAuthenticatedUser.md) | Get-GHRemoveCodespaceSecretForAuthenticatedUser | DELETE | `/user/codespaces/secrets/{secret_name}` | Delete a secret for the authenticated user |
| [Remove-GitHubCodespaceSelectedRepoFromOrgSecret](Remove-GitHubCodespaceSelectedRepoFromOrgSecret.md) | Get-GHRemoveCodespaceSelectedRepoFromOrgSecret | DELETE | `/orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}` | Remove selected repository from an organization secret |
| [Set-GitHubCodespaceAccess](Set-GitHubCodespaceAccess.md) | Get-GHSetCodespaceAccess | PUT | `/orgs/{org}/codespaces/access` | Manage access control for organization codespaces |
| [Set-GitHubCodespaceAddRepositoryForSecretForAuthenticatedUser](Set-GitHubCodespaceAddRepositoryForSecretForAuthenticatedUser.md) | Get-GHSetCodespaceAddRepositoryForSecretForAuthenticatedUser | PUT | `/user/codespaces/secrets/{secret_name}/repositories/{repository_id}` | Add a selected repository to a user secret |
| [Set-GitHubCodespaceAddSelectedRepoToOrgSecret](Set-GitHubCodespaceAddSelectedRepoToOrgSecret.md) | Get-GHSetCodespaceAddSelectedRepoToOrgSecret | PUT | `/orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}` | Add selected repository to an organization secret |
| [Set-GitHubCodespaceForAuthenticatedUser](Set-GitHubCodespaceForAuthenticatedUser.md) | Get-GHSetCodespaceForAuthenticatedUser | PATCH | `/user/codespaces/{codespace_name}` | Update a codespace for the authenticated user |
| [Set-GitHubCodespaceOrgSecret](Set-GitHubCodespaceOrgSecret.md) | Get-GHSetCodespaceOrgSecret | PUT | `/orgs/{org}/codespaces/secrets/{secret_name}` | Create or update an organization secret |
| [Set-GitHubCodespaceRepoSecret](Set-GitHubCodespaceRepoSecret.md) | Get-GHSetCodespaceRepoSecret | PUT | `/repos/{owner}/{repo}/codespaces/secrets/{secret_name}` | Create or update a repository secret |
| [Set-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser](Set-GitHubCodespaceRepositoriesForSecretForAuthenticatedUser.md) | Get-GHSetCodespaceRepositoriesForSecretForAuthenticatedUser | PUT | `/user/codespaces/secrets/{secret_name}/repositories` | Set selected repositories for a user secret |
| [Set-GitHubCodespaceSecretForAuthenticatedUser](Set-GitHubCodespaceSecretForAuthenticatedUser.md) | Get-GHSetCodespaceSecretForAuthenticatedUser | PUT | `/user/codespaces/secrets/{secret_name}` | Create or update a secret for the authenticated user |
| [Set-GitHubCodespaceSelectedReposForOrgSecret](Set-GitHubCodespaceSelectedReposForOrgSecret.md) | Get-GHSetCodespaceSelectedReposForOrgSecret | PUT | `/orgs/{org}/codespaces/secrets/{secret_name}/repositories` | Set selected repositories for an organization secret |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
