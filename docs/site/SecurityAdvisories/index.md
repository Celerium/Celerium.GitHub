---
title: SecurityAdvisories
parent: Commands
has_children: true
nav_order: 50
---

# SecurityAdvisories

{: .highlight }
14 commands (GET 7, PATCH 2, POST 5). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubSecurityAdvisoryGlobalAdvisories](Get-GitHubSecurityAdvisoryGlobalAdvisories.md) | Get-GHSecurityAdvisoryGlobalAdvisories | GET | `/advisories` | List global security advisories |
| [Get-GitHubSecurityAdvisoryGlobalAdvisory](Get-GitHubSecurityAdvisoryGlobalAdvisory.md) | Get-GHSecurityAdvisoryGlobalAdvisory | GET | `/advisories/{ghsa_id}` | Get a global security advisory |
| [Get-GitHubSecurityAdvisoryOrgRepositoryAdvisories](Get-GitHubSecurityAdvisoryOrgRepositoryAdvisories.md) | Get-GHSecurityAdvisoryOrgRepositoryAdvisories | GET | `/orgs/{org}/security-advisories` | List repository security advisories for an organization |
| [Get-GitHubSecurityAdvisoryRepositoryAdvisories](Get-GitHubSecurityAdvisoryRepositoryAdvisories.md) | Get-GHSecurityAdvisoryRepositoryAdvisories | GET | `/repos/{owner}/{repo}/security-advisories` | List repository security advisories |
| [Get-GitHubSecurityAdvisoryRepositoryAdvisory](Get-GitHubSecurityAdvisoryRepositoryAdvisory.md) | Get-GHSecurityAdvisoryRepositoryAdvisory | GET | `/repos/{owner}/{repo}/security-advisories/{ghsa_id}` | Get a repository security advisory |
| [Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment](Get-GitHubSecurityAdvisoryRepositoryAdvisoryComment.md) | Get-GHSecurityAdvisoryRepositoryAdvisoryComment | GET | `/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}` | Get a repository advisory comment |
| [Get-GitHubSecurityAdvisoryRepositoryAdvisoryComments](Get-GitHubSecurityAdvisoryRepositoryAdvisoryComments.md) | Get-GHSecurityAdvisoryRepositoryAdvisoryComments | GET | `/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments` | List repository security advisory comments |
| [New-GitHubSecurityAdvisoryFork](New-GitHubSecurityAdvisoryFork.md) | Get-GHNewSecurityAdvisoryFork | POST | `/repos/{owner}/{repo}/security-advisories/{ghsa_id}/forks` | Create a temporary private fork |
| [New-GitHubSecurityAdvisoryPrivateVulnerabilityReport](New-GitHubSecurityAdvisoryPrivateVulnerabilityReport.md) | Get-GHNewSecurityAdvisoryPrivateVulnerabilityReport | POST | `/repos/{owner}/{repo}/security-advisories/reports` | Privately report a security vulnerability |
| [New-GitHubSecurityAdvisoryRepositoryAdvisory](New-GitHubSecurityAdvisoryRepositoryAdvisory.md) | Get-GHNewSecurityAdvisoryRepositoryAdvisory | POST | `/repos/{owner}/{repo}/security-advisories` | Create a repository security advisory |
| [New-GitHubSecurityAdvisoryRepositoryAdvisoryComment](New-GitHubSecurityAdvisoryRepositoryAdvisoryComment.md) | Get-GHNewSecurityAdvisoryRepositoryAdvisoryComment | POST | `/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments` | Create a repository advisory comment |
| [New-GitHubSecurityAdvisoryRepositoryAdvisoryCveRequest](New-GitHubSecurityAdvisoryRepositoryAdvisoryCveRequest.md) | Get-GHNewSecurityAdvisoryRepositoryAdvisoryCveRequest | POST | `/repos/{owner}/{repo}/security-advisories/{ghsa_id}/cve` | Request a CVE for a repository security advisory |
| [Set-GitHubSecurityAdvisoryRepositoryAdvisory](Set-GitHubSecurityAdvisoryRepositoryAdvisory.md) | Get-GHSetSecurityAdvisoryRepositoryAdvisory | PATCH | `/repos/{owner}/{repo}/security-advisories/{ghsa_id}` | Update a repository security advisory |
| [Set-GitHubSecurityAdvisoryRepositoryAdvisoryComment](Set-GitHubSecurityAdvisoryRepositoryAdvisoryComment.md) | Get-GHSetSecurityAdvisoryRepositoryAdvisoryComment | PATCH | `/repos/{owner}/{repo}/security-advisories/{ghsa_id}/comments/{comment_id}` | Update a repository advisory comment |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
