---
title: Gists
parent: Commands
has_children: true
nav_order: 28
---

# Gists

{: .highlight }
20 commands (DELETE 3, GET 11, PATCH 2, POST 3, PUT 1). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubGist](Get-GitHubGist.md) | Get-GHGist | GET | `/gists/{gist_id}` | Get a gist |
| [Get-GitHubGistCheckIsStarred](Get-GitHubGistCheckIsStarred.md) | Get-GHGistCheckIsStarred | GET | `/gists/{gist_id}/star` | Check if a gist is starred |
| [Get-GitHubGistComment](Get-GitHubGistComment.md) | Get-GHGistComment | GET | `/gists/{gist_id}/comments/{comment_id}` | Get a gist comment |
| [Get-GitHubGistComments](Get-GitHubGistComments.md) | Get-GHGistComments | GET | `/gists/{gist_id}/comments` | List gist comments |
| [Get-GitHubGistCommits](Get-GitHubGistCommits.md) | Get-GHGistCommits | GET | `/gists/{gist_id}/commits` | List gist commits |
| [Get-GitHubGistForUser](Get-GitHubGistForUser.md) | Get-GHGistForUser | GET | `/users/{username}/gists` | List gists for a user |
| [Get-GitHubGistForks](Get-GitHubGistForks.md) | Get-GHGistForks | GET | `/gists/{gist_id}/forks` | List gist forks |
| [Get-GitHubGistList](Get-GitHubGistList.md) | Get-GHGistList | GET | `/gists` | List gists for the authenticated user |
| [Get-GitHubGistPublic](Get-GitHubGistPublic.md) | Get-GHGistPublic | GET | `/gists/public` | List public gists |
| [Get-GitHubGistRevision](Get-GitHubGistRevision.md) | Get-GHGistRevision | GET | `/gists/{gist_id}/{sha}` | Get a gist revision |
| [Get-GitHubGistStarred](Get-GitHubGistStarred.md) | Get-GHGistStarred | GET | `/gists/starred` | List starred gists |
| [New-GitHubGist](New-GitHubGist.md) | Get-GHNewGist | POST | `/gists` | Create a gist |
| [New-GitHubGistComment](New-GitHubGistComment.md) | Get-GHNewGistComment | POST | `/gists/{gist_id}/comments` | Create a gist comment |
| [New-GitHubGistFork](New-GitHubGistFork.md) | Get-GHNewGistFork | POST | `/gists/{gist_id}/forks` | Fork a gist |
| [Remove-GitHubGist](Remove-GitHubGist.md) | Get-GHRemoveGist | DELETE | `/gists/{gist_id}` | Delete a gist |
| [Remove-GitHubGistComment](Remove-GitHubGistComment.md) | Get-GHRemoveGistComment | DELETE | `/gists/{gist_id}/comments/{comment_id}` | Delete a gist comment |
| [Remove-GitHubGistUnstar](Remove-GitHubGistUnstar.md) | Get-GHRemoveGistUnstar | DELETE | `/gists/{gist_id}/star` | Unstar a gist |
| [Set-GitHubGist](Set-GitHubGist.md) | Get-GHSetGist | PATCH | `/gists/{gist_id}` | Update a gist |
| [Set-GitHubGistComment](Set-GitHubGistComment.md) | Get-GHSetGistComment | PATCH | `/gists/{gist_id}/comments/{comment_id}` | Update a gist comment |
| [Set-GitHubGistStar](Set-GitHubGistStar.md) | Get-GHSetGistStar | PUT | `/gists/{gist_id}/star` | Star a gist |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
