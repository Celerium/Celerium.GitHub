---
title: Licenses
parent: Commands
has_children: true
nav_order: 33
---

# Licenses

{: .highlight }
3 commands (GET 3). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubLicense](Get-GitHubLicense.md) | Get-GHLicense | GET | `/licenses/{license}` | Get a license |
| [Get-GitHubLicenseAllCommonlyUsed](Get-GitHubLicenseAllCommonlyUsed.md) | Get-GHLicenseAllCommonlyUsed | GET | `/licenses` | Get all commonly used licenses |
| [Get-GitHubLicenseForRepo](Get-GitHubLicenseForRepo.md) | Get-GHLicenseForRepo | GET | `/repos/{owner}/{repo}/license` | Get the license for a repository |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
