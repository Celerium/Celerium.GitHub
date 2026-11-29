---
title: CodeQuality
parent: Commands
has_children: true
nav_order: 12
---

# CodeQuality

{: .highlight }
4 commands (GET 3, PATCH 1). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubCodeQualityFinding](Get-GitHubCodeQualityFinding.md) | Get-GHCodeQualityFinding | GET | `/repos/{owner}/{repo}/code-quality/findings/{finding_number}` | Get a code quality finding |
| [Get-GitHubCodeQualityFindingsForRepo](Get-GitHubCodeQualityFindingsForRepo.md) | Get-GHCodeQualityFindingsForRepo | GET | `/repos/{owner}/{repo}/code-quality/findings` | List code quality findings for a repository |
| [Get-GitHubCodeQualitySetup](Get-GitHubCodeQualitySetup.md) | Get-GHCodeQualitySetup | GET | `/repos/{owner}/{repo}/code-quality/setup` | Get a code quality setup configuration |
| [Set-GitHubCodeQualitySetup](Set-GitHubCodeQualitySetup.md) | Get-GHSetCodeQualitySetup | PATCH | `/repos/{owner}/{repo}/code-quality/setup` | Update a code quality setup configuration |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
