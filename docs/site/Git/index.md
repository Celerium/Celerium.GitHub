---
title: Git
parent: Commands
has_children: true
nav_order: 29
---

# Git

{: .highlight }
13 commands (DELETE 1, GET 6, PATCH 1, POST 5). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubGitBlob](Get-GitHubGitBlob.md) | Get-GHGitBlob | GET | `/repos/{owner}/{repo}/git/blobs/{file_sha}` | Get a blob |
| [Get-GitHubGitCommit](Get-GitHubGitCommit.md) | Get-GHGitCommit | GET | `/repos/{owner}/{repo}/git/commits/{commit_sha}` | Get a commit object |
| [Get-GitHubGitMatchingRefs](Get-GitHubGitMatchingRefs.md) | Get-GHGitMatchingRefs | GET | `/repos/{owner}/{repo}/git/matching-refs/{ref}` | List matching references |
| [Get-GitHubGitRef](Get-GitHubGitRef.md) | Get-GHGitRef | GET | `/repos/{owner}/{repo}/git/ref/{ref}` | Get a reference |
| [Get-GitHubGitTag](Get-GitHubGitTag.md) | Get-GHGitTag | GET | `/repos/{owner}/{repo}/git/tags/{tag_sha}` | Get a tag |
| [Get-GitHubGitTree](Get-GitHubGitTree.md) | Get-GHGitTree | GET | `/repos/{owner}/{repo}/git/trees/{tree_sha}` | Get a tree |
| [New-GitHubGitBlob](New-GitHubGitBlob.md) | Get-GHNewGitBlob | POST | `/repos/{owner}/{repo}/git/blobs` | Create a blob |
| [New-GitHubGitCommit](New-GitHubGitCommit.md) | Get-GHNewGitCommit | POST | `/repos/{owner}/{repo}/git/commits` | Create a commit |
| [New-GitHubGitRef](New-GitHubGitRef.md) | Get-GHNewGitRef | POST | `/repos/{owner}/{repo}/git/refs` | Create a reference |
| [New-GitHubGitTag](New-GitHubGitTag.md) | Get-GHNewGitTag | POST | `/repos/{owner}/{repo}/git/tags` | Create a tag object |
| [New-GitHubGitTree](New-GitHubGitTree.md) | Get-GHNewGitTree | POST | `/repos/{owner}/{repo}/git/trees` | Create a tree |
| [Remove-GitHubGitRef](Remove-GitHubGitRef.md) | Get-GHRemoveGitRef | DELETE | `/repos/{owner}/{repo}/git/refs/{ref}` | Delete a reference |
| [Set-GitHubGitRef](Set-GitHubGitRef.md) | Get-GHSetGitRef | PATCH | `/repos/{owner}/{repo}/git/refs/{ref}` | Update a reference |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
