---
title: CodeSecurity
parent: Commands
has_children: true
nav_order: 14
---

# CodeSecurity

{: .highlight }
20 commands (DELETE 3, GET 9, PATCH 2, POST 4, PUT 2). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubCodeSecurityConfiguration](Get-GitHubCodeSecurityConfiguration.md) | Get-GHCodeSecurityConfiguration | GET | `/orgs/{org}/code-security/configurations/{configuration_id}` | Get a code security configuration |
| [Get-GitHubCodeSecurityConfigurationForRepository](Get-GitHubCodeSecurityConfigurationForRepository.md) | Get-GHCodeSecurityConfigurationForRepository | GET | `/repos/{owner}/{repo}/code-security-configuration` | Get the code security configuration associated with a repository |
| [Get-GitHubCodeSecurityConfigurationsForEnterprise](Get-GitHubCodeSecurityConfigurationsForEnterprise.md) | Get-GHCodeSecurityConfigurationsForEnterprise | GET | `/enterprises/{enterprise}/code-security/configurations` | Get code security configurations for an enterprise |
| [Get-GitHubCodeSecurityConfigurationsForOrg](Get-GitHubCodeSecurityConfigurationsForOrg.md) | Get-GHCodeSecurityConfigurationsForOrg | GET | `/orgs/{org}/code-security/configurations` | Get code security configurations for an organization |
| [Get-GitHubCodeSecurityDefaultConfigurations](Get-GitHubCodeSecurityDefaultConfigurations.md) | Get-GHCodeSecurityDefaultConfigurations | GET | `/orgs/{org}/code-security/configurations/defaults` | Get default code security configurations |
| [Get-GitHubCodeSecurityDefaultConfigurationsForEnterprise](Get-GitHubCodeSecurityDefaultConfigurationsForEnterprise.md) | Get-GHCodeSecurityDefaultConfigurationsForEnterprise | GET | `/enterprises/{enterprise}/code-security/configurations/defaults` | Get default code security configurations for an enterprise |
| [Get-GitHubCodeSecurityRepositoriesForConfiguration](Get-GitHubCodeSecurityRepositoriesForConfiguration.md) | Get-GHCodeSecurityRepositoriesForConfiguration | GET | `/orgs/{org}/code-security/configurations/{configuration_id}/repositories` | Get repositories associated with a code security configuration |
| [Get-GitHubCodeSecurityRepositoriesForEnterpriseConfiguration](Get-GitHubCodeSecurityRepositoriesForEnterpriseConfiguration.md) | Get-GHCodeSecurityRepositoriesForEnterpriseConfiguration | GET | `/enterprises/{enterprise}/code-security/configurations/{configuration_id}/repositories` | Get repositories associated with an enterprise code security configuration |
| [Get-GitHubCodeSecuritySingleConfigurationForEnterprise](Get-GitHubCodeSecuritySingleConfigurationForEnterprise.md) | Get-GHCodeSecuritySingleConfigurationForEnterprise | GET | `/enterprises/{enterprise}/code-security/configurations/{configuration_id}` | Retrieve a code security configuration of an enterprise |
| [New-GitHubCodeSecurityAttachConfiguration](New-GitHubCodeSecurityAttachConfiguration.md) | Get-GHNewCodeSecurityAttachConfiguration | POST | `/orgs/{org}/code-security/configurations/{configuration_id}/attach` | Attach a configuration to repositories |
| [New-GitHubCodeSecurityAttachEnterpriseConfiguration](New-GitHubCodeSecurityAttachEnterpriseConfiguration.md) | Get-GHNewCodeSecurityAttachEnterpriseConfiguration | POST | `/enterprises/{enterprise}/code-security/configurations/{configuration_id}/attach` | Attach an enterprise configuration to repositories |
| [New-GitHubCodeSecurityConfiguration](New-GitHubCodeSecurityConfiguration.md) | Get-GHNewCodeSecurityConfiguration | POST | `/orgs/{org}/code-security/configurations` | Create a code security configuration |
| [New-GitHubCodeSecurityConfigurationForEnterprise](New-GitHubCodeSecurityConfigurationForEnterprise.md) | Get-GHNewCodeSecurityConfigurationForEnterprise | POST | `/enterprises/{enterprise}/code-security/configurations` | Create a code security configuration for an enterprise |
| [Remove-GitHubCodeSecurityConfiguration](Remove-GitHubCodeSecurityConfiguration.md) | Get-GHRemoveCodeSecurityConfiguration | DELETE | `/orgs/{org}/code-security/configurations/{configuration_id}` | Delete a code security configuration |
| [Remove-GitHubCodeSecurityConfigurationForEnterprise](Remove-GitHubCodeSecurityConfigurationForEnterprise.md) | Get-GHRemoveCodeSecurityConfigurationForEnterprise | DELETE | `/enterprises/{enterprise}/code-security/configurations/{configuration_id}` | Delete a code security configuration for an enterprise |
| [Remove-GitHubCodeSecurityDetachConfiguration](Remove-GitHubCodeSecurityDetachConfiguration.md) | Get-GHRemoveCodeSecurityDetachConfiguration | DELETE | `/orgs/{org}/code-security/configurations/detach` | Detach configurations from repositories |
| [Set-GitHubCodeSecurityConfiguration](Set-GitHubCodeSecurityConfiguration.md) | Get-GHSetCodeSecurityConfiguration | PATCH | `/orgs/{org}/code-security/configurations/{configuration_id}` | Update a code security configuration |
| [Set-GitHubCodeSecurityConfigurationAsDefault](Set-GitHubCodeSecurityConfigurationAsDefault.md) | Get-GHSetCodeSecurityConfigurationAsDefault | PUT | `/orgs/{org}/code-security/configurations/{configuration_id}/defaults` | Set a code security configuration as a default for an organization |
| [Set-GitHubCodeSecurityConfigurationAsDefaultForEnterprise](Set-GitHubCodeSecurityConfigurationAsDefaultForEnterprise.md) | Get-GHSetCodeSecurityConfigurationAsDefaultForEnterprise | PUT | `/enterprises/{enterprise}/code-security/configurations/{configuration_id}/defaults` | Set a code security configuration as a default for an enterprise |
| [Set-GitHubCodeSecurityEnterpriseConfiguration](Set-GitHubCodeSecurityEnterpriseConfiguration.md) | Get-GHSetCodeSecurityEnterpriseConfiguration | PATCH | `/enterprises/{enterprise}/code-security/configurations/{configuration_id}` | Update a custom code security configuration for an enterprise |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
