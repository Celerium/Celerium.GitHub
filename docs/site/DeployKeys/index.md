---
title: DeployKeys
parent: Commands
has_children: true
nav_order: 25
---

# DeployKeys

{: .highlight }
4 commands (DELETE 1, GET 2, POST 1). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubRepositoryDeployKey](Get-GitHubRepositoryDeployKey.md) | Get-GHRepositoryDeployKey | GET | `/repos/{owner}/{repo}/keys/{key_id}` | Get a deploy key |
| [Get-GitHubRepositoryDeployKeys](Get-GitHubRepositoryDeployKeys.md) | Get-GHRepositoryDeployKeys | GET | `/repos/{owner}/{repo}/keys` | List deploy keys |
| [New-GitHubRepositoryDeployKey](New-GitHubRepositoryDeployKey.md) | Get-GHNewRepositoryDeployKey | POST | `/repos/{owner}/{repo}/keys` | Create a deploy key |
| [Remove-GitHubRepositoryDeployKey](Remove-GitHubRepositoryDeployKey.md) | Get-GHRemoveRepositoryDeployKey | DELETE | `/repos/{owner}/{repo}/keys/{key_id}` | Delete a deploy key |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
