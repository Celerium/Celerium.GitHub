---
title: Releases
parent: Commands
has_children: true
nav_order: 46
---

# Releases

{: .highlight }
13 commands (DELETE 2, GET 6, PATCH 2, POST 3). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubRepositoryLatestRelease](Get-GitHubRepositoryLatestRelease.md) | Get-GHRepositoryLatestRelease | GET | `/repos/{owner}/{repo}/releases/latest` | Get the latest release |
| [Get-GitHubRepositoryRelease](Get-GitHubRepositoryRelease.md) | Get-GHRepositoryRelease | GET | `/repos/{owner}/{repo}/releases/{release_id}` | Get a release |
| [Get-GitHubRepositoryReleaseAsset](Get-GitHubRepositoryReleaseAsset.md) | Get-GHRepositoryReleaseAsset | GET | `/repos/{owner}/{repo}/releases/assets/{asset_id}` | Get a release asset |
| [Get-GitHubRepositoryReleaseAssets](Get-GitHubRepositoryReleaseAssets.md) | Get-GHRepositoryReleaseAssets | GET | `/repos/{owner}/{repo}/releases/{release_id}/assets` | List release assets |
| [Get-GitHubRepositoryReleaseByTag](Get-GitHubRepositoryReleaseByTag.md) | Get-GHRepositoryReleaseByTag | GET | `/repos/{owner}/{repo}/releases/tags/{tag}` | Get a release by tag name |
| [Get-GitHubRepositoryReleases](Get-GitHubRepositoryReleases.md) | Get-GHRepositoryReleases | GET | `/repos/{owner}/{repo}/releases` | List releases |
| [New-GitHubRepositoryGenerateReleaseNotes](New-GitHubRepositoryGenerateReleaseNotes.md) | Get-GHNewRepositoryGenerateReleaseNotes | POST | `/repos/{owner}/{repo}/releases/generate-notes` | Generate release notes content for a release |
| [New-GitHubRepositoryRelease](New-GitHubRepositoryRelease.md) | Get-GHNewRepositoryRelease | POST | `/repos/{owner}/{repo}/releases` | Create a release |
| [New-GitHubRepositoryUploadReleaseAsset](New-GitHubRepositoryUploadReleaseAsset.md) | Get-GHNewRepositoryUploadReleaseAsset | POST | `/repos/{owner}/{repo}/releases/{release_id}/assets` | Upload a release asset |
| [Remove-GitHubRepositoryRelease](Remove-GitHubRepositoryRelease.md) | Get-GHRemoveRepositoryRelease | DELETE | `/repos/{owner}/{repo}/releases/{release_id}` | Delete a release |
| [Remove-GitHubRepositoryReleaseAsset](Remove-GitHubRepositoryReleaseAsset.md) | Get-GHRemoveRepositoryReleaseAsset | DELETE | `/repos/{owner}/{repo}/releases/assets/{asset_id}` | Delete a release asset |
| [Set-GitHubRepositoryRelease](Set-GitHubRepositoryRelease.md) | Get-GHSetRepositoryRelease | PATCH | `/repos/{owner}/{repo}/releases/{release_id}` | Update a release |
| [Set-GitHubRepositoryReleaseAsset](Set-GitHubRepositoryReleaseAsset.md) | Get-GHSetRepositoryReleaseAsset | PATCH | `/repos/{owner}/{repo}/releases/assets/{asset_id}` | Update a release asset |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
