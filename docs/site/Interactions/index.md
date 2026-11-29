---
title: Interactions
parent: Commands
has_children: true
nav_order: 31
---

# Interactions

{: .highlight }
16 commands (DELETE 4, GET 6, PATCH 2, PUT 4). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubInteractionPullRequestBypassListForRepo](Get-GitHubInteractionPullRequestBypassListForRepo.md) | Get-GHInteractionPullRequestBypassListForRepo | GET | `/repos/{owner}/{repo}/interaction-limits/pulls/bypass-list` | Get pull request creation cap bypass list for a repository |
| [Get-GitHubInteractionPullRequestCreationCapForOrg](Get-GitHubInteractionPullRequestCreationCapForOrg.md) | Get-GHInteractionPullRequestCreationCapForOrg | GET | `/orgs/{org}/interaction-limits/pulls/creation-cap` | Get pull request creation cap for an org |
| [Get-GitHubInteractionPullRequestCreationCapForRepo](Get-GitHubInteractionPullRequestCreationCapForRepo.md) | Get-GHInteractionPullRequestCreationCapForRepo | GET | `/repos/{owner}/{repo}/interaction-limits/pulls/creation-cap` | Get pull request creation cap for a repository |
| [Get-GitHubInteractionRestrictionsForAuthenticatedUser](Get-GitHubInteractionRestrictionsForAuthenticatedUser.md) | Get-GHInteractionRestrictionsForAuthenticatedUser | GET | `/user/interaction-limits` | Get interaction restrictions for your public repositories |
| [Get-GitHubInteractionRestrictionsForOrg](Get-GitHubInteractionRestrictionsForOrg.md) | Get-GHInteractionRestrictionsForOrg | GET | `/orgs/{org}/interaction-limits` | Get interaction restrictions for an organization |
| [Get-GitHubInteractionRestrictionsForRepo](Get-GitHubInteractionRestrictionsForRepo.md) | Get-GHInteractionRestrictionsForRepo | GET | `/repos/{owner}/{repo}/interaction-limits` | Get interaction restrictions for a repository |
| [Remove-GitHubInteractionPullRequestBypassListForRepo](Remove-GitHubInteractionPullRequestBypassListForRepo.md) | Get-GHRemoveInteractionPullRequestBypassListForRepo | DELETE | `/repos/{owner}/{repo}/interaction-limits/pulls/bypass-list` | Remove users from the pull request creation cap bypass list for a repository |
| [Remove-GitHubInteractionRestrictionsForAuthenticatedUser](Remove-GitHubInteractionRestrictionsForAuthenticatedUser.md) | Get-GHRemoveInteractionRestrictionsForAuthenticatedUser | DELETE | `/user/interaction-limits` | Remove interaction restrictions from your public repositories |
| [Remove-GitHubInteractionRestrictionsForOrg](Remove-GitHubInteractionRestrictionsForOrg.md) | Get-GHRemoveInteractionRestrictionsForOrg | DELETE | `/orgs/{org}/interaction-limits` | Remove interaction restrictions for an organization |
| [Remove-GitHubInteractionRestrictionsForRepo](Remove-GitHubInteractionRestrictionsForRepo.md) | Get-GHRemoveInteractionRestrictionsForRepo | DELETE | `/repos/{owner}/{repo}/interaction-limits` | Remove interaction restrictions for a repository |
| [Set-GitHubInteractionPullRequestBypassListForRepo](Set-GitHubInteractionPullRequestBypassListForRepo.md) | Get-GHSetInteractionPullRequestBypassListForRepo | PUT | `/repos/{owner}/{repo}/interaction-limits/pulls/bypass-list` | Add users to the pull request creation cap bypass list for a repository |
| [Set-GitHubInteractionPullRequestCreationCapForOrg](Set-GitHubInteractionPullRequestCreationCapForOrg.md) | Get-GHSetInteractionPullRequestCreationCapForOrg | PATCH | `/orgs/{org}/interaction-limits/pulls/creation-cap` | Update pull request creation cap for an org |
| [Set-GitHubInteractionPullRequestCreationCapForRepo](Set-GitHubInteractionPullRequestCreationCapForRepo.md) | Get-GHSetInteractionPullRequestCreationCapForRepo | PATCH | `/repos/{owner}/{repo}/interaction-limits/pulls/creation-cap` | Update pull request creation cap for a repository |
| [Set-GitHubInteractionRestrictionsForAuthenticatedUser](Set-GitHubInteractionRestrictionsForAuthenticatedUser.md) | Get-GHSetInteractionRestrictionsForAuthenticatedUser | PUT | `/user/interaction-limits` | Set interaction restrictions for your public repositories |
| [Set-GitHubInteractionRestrictionsForOrg](Set-GitHubInteractionRestrictionsForOrg.md) | Get-GHSetInteractionRestrictionsForOrg | PUT | `/orgs/{org}/interaction-limits` | Set interaction restrictions for an organization |
| [Set-GitHubInteractionRestrictionsForRepo](Set-GitHubInteractionRestrictionsForRepo.md) | Get-GHSetInteractionRestrictionsForRepo | PUT | `/repos/{owner}/{repo}/interaction-limits` | Set interaction restrictions for a repository |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
