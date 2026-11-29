---
title: Pages
parent: Commands
has_children: true
nav_order: 40
---

# Pages

{: .highlight }
12 commands (DELETE 1, GET 6, POST 4, PUT 1). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubRepositoryLatestPagesBuild](Get-GitHubRepositoryLatestPagesBuild.md) | Get-GHRepositoryLatestPagesBuild | GET | `/repos/{owner}/{repo}/pages/builds/latest` | Get latest Pages build |
| [Get-GitHubRepositoryPages](Get-GitHubRepositoryPages.md) | Get-GHRepositoryPages | GET | `/repos/{owner}/{repo}/pages` | Get a GitHub Pages site |
| [Get-GitHubRepositoryPagesBuild](Get-GitHubRepositoryPagesBuild.md) | Get-GHRepositoryPagesBuild | GET | `/repos/{owner}/{repo}/pages/builds/{build_id}` | Get GitHub Pages build |
| [Get-GitHubRepositoryPagesBuilds](Get-GitHubRepositoryPagesBuilds.md) | Get-GHRepositoryPagesBuilds | GET | `/repos/{owner}/{repo}/pages/builds` | List GitHub Pages builds |
| [Get-GitHubRepositoryPagesDeployment](Get-GitHubRepositoryPagesDeployment.md) | Get-GHRepositoryPagesDeployment | GET | `/repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}` | Get the status of a GitHub Pages deployment |
| [Get-GitHubRepositoryPagesHealthCheck](Get-GitHubRepositoryPagesHealthCheck.md) | Get-GHRepositoryPagesHealthCheck | GET | `/repos/{owner}/{repo}/pages/health` | Get a DNS health check for GitHub Pages |
| [New-GitHubRepositoryCancelPagesDeployment](New-GitHubRepositoryCancelPagesDeployment.md) | Get-GHNewRepositoryCancelPagesDeployment | POST | `/repos/{owner}/{repo}/pages/deployments/{pages_deployment_id}/cancel` | Cancel a GitHub Pages deployment |
| [New-GitHubRepositoryPagesDeployment](New-GitHubRepositoryPagesDeployment.md) | Get-GHNewRepositoryPagesDeployment | POST | `/repos/{owner}/{repo}/pages/deployments` | Create a GitHub Pages deployment |
| [New-GitHubRepositoryPagesSite](New-GitHubRepositoryPagesSite.md) | Get-GHNewRepositoryPagesSite | POST | `/repos/{owner}/{repo}/pages` | Create a GitHub Pages site |
| [New-GitHubRepositoryRequestPagesBuild](New-GitHubRepositoryRequestPagesBuild.md) | Get-GHNewRepositoryRequestPagesBuild | POST | `/repos/{owner}/{repo}/pages/builds` | Request a GitHub Pages build |
| [Remove-GitHubRepositoryPagesSite](Remove-GitHubRepositoryPagesSite.md) | Get-GHRemoveRepositoryPagesSite | DELETE | `/repos/{owner}/{repo}/pages` | Delete a GitHub Pages site |
| [Set-GitHubRepositoryInformationAboutPagesSite](Set-GitHubRepositoryInformationAboutPagesSite.md) | Get-GHSetRepositoryInformationAboutPagesSite | PUT | `/repos/{owner}/{repo}/pages` | Update information about a GitHub Pages site |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
