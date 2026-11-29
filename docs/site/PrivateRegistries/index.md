---
title: PrivateRegistries
parent: Commands
has_children: true
nav_order: 41
---

# PrivateRegistries

{: .highlight }
6 commands (DELETE 1, GET 3, PATCH 1, POST 1). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubPrivateRegistryOrgPrivateRegistries](Get-GitHubPrivateRegistryOrgPrivateRegistries.md) | Get-GHPrivateRegistryOrgPrivateRegistries | GET | `/orgs/{org}/private-registries` | List private registries for an organization |
| [Get-GitHubPrivateRegistryOrgPrivateRegistry](Get-GitHubPrivateRegistryOrgPrivateRegistry.md) | Get-GHPrivateRegistryOrgPrivateRegistry | GET | `/orgs/{org}/private-registries/{secret_name}` | Get a private registry for an organization |
| [Get-GitHubPrivateRegistryOrgPublicKey](Get-GitHubPrivateRegistryOrgPublicKey.md) | Get-GHPrivateRegistryOrgPublicKey | GET | `/orgs/{org}/private-registries/public-key` | Get private registries public key for an organization |
| [New-GitHubPrivateRegistryOrgPrivateRegistry](New-GitHubPrivateRegistryOrgPrivateRegistry.md) | Get-GHNewPrivateRegistryOrgPrivateRegistry | POST | `/orgs/{org}/private-registries` | Create a private registry for an organization |
| [Remove-GitHubPrivateRegistryOrgPrivateRegistry](Remove-GitHubPrivateRegistryOrgPrivateRegistry.md) | Get-GHRemovePrivateRegistryOrgPrivateRegistry | DELETE | `/orgs/{org}/private-registries/{secret_name}` | Delete a private registry for an organization |
| [Set-GitHubPrivateRegistryOrgPrivateRegistry](Set-GitHubPrivateRegistryOrgPrivateRegistry.md) | Get-GHSetPrivateRegistryOrgPrivateRegistry | PATCH | `/orgs/{org}/private-registries/{secret_name}` | Update a private registry for an organization |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
