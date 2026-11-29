---
title: DependencyGraph
parent: Commands
has_children: true
nav_order: 24
---

# DependencyGraph

{: .highlight }
5 commands (GET 4, POST 1). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubDependencyGraphDiffRange](Get-GitHubDependencyGraphDiffRange.md) | Get-GHDependencyGraphDiffRange | GET | `/repos/{owner}/{repo}/dependency-graph/compare/{basehead}` | Get a diff of the dependencies between commits |
| [Get-GitHubDependencyGraphExportSbom](Get-GitHubDependencyGraphExportSbom.md) | Get-GHDependencyGraphExportSbom | GET | `/repos/{owner}/{repo}/dependency-graph/sbom` | Export a software bill of materials (SBOM) for a repository. |
| [Get-GitHubDependencyGraphFetchSbomReport](Get-GitHubDependencyGraphFetchSbomReport.md) | Get-GHDependencyGraphFetchSbomReport | GET | `/repos/{owner}/{repo}/dependency-graph/sbom/fetch-report/{sbom_uuid}` | Fetch a software bill of materials (SBOM) for a repository. |
| [Get-GitHubDependencyGraphGenerateSbomReport](Get-GitHubDependencyGraphGenerateSbomReport.md) | Get-GHDependencyGraphGenerateSbomReport | GET | `/repos/{owner}/{repo}/dependency-graph/sbom/generate-report` | Request generation of a software bill of materials (SBOM) for a repository. |
| [New-GitHubDependencyGraphRepositorySnapshot](New-GitHubDependencyGraphRepositorySnapshot.md) | Get-GHNewDependencyGraphRepositorySnapshot | POST | `/repos/{owner}/{repo}/dependency-graph/snapshots` | Create a snapshot of dependencies for a repository |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
