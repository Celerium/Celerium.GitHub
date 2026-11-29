---
title: Branches
parent: Commands
has_children: true
nav_order: 8
---

# Branches

{: .highlight }
38 commands (DELETE 10, GET 12, PATCH 2, POST 9, PUT 5). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubRepositoryAccessRestrictions](Get-GitHubRepositoryAccessRestrictions.md) | Get-GHRepositoryAccessRestrictions | GET | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions` | Get access restrictions |
| [Get-GitHubRepositoryAdminBranchProtection](Get-GitHubRepositoryAdminBranchProtection.md) | Get-GHRepositoryAdminBranchProtection | GET | `/repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins` | Get admin branch protection |
| [Get-GitHubRepositoryAllStatusCheckContexts](Get-GitHubRepositoryAllStatusCheckContexts.md) | Get-GHRepositoryAllStatusCheckContexts | GET | `/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts` | Get all status check contexts |
| [Get-GitHubRepositoryAppsWithAccessToProtectedBranch](Get-GitHubRepositoryAppsWithAccessToProtectedBranch.md) | Get-GHRepositoryAppsWithAccessToProtectedBranch | GET | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps` | Get apps with access to the protected branch |
| [Get-GitHubRepositoryBranch](Get-GitHubRepositoryBranch.md) | Get-GHRepositoryBranch | GET | `/repos/{owner}/{repo}/branches/{branch}` | Get a branch |
| [Get-GitHubRepositoryBranchProtection](Get-GitHubRepositoryBranchProtection.md) | Get-GHRepositoryBranchProtection | GET | `/repos/{owner}/{repo}/branches/{branch}/protection` | Get branch protection |
| [Get-GitHubRepositoryBranches](Get-GitHubRepositoryBranches.md) | Get-GHRepositoryBranches | GET | `/repos/{owner}/{repo}/branches` | List branches |
| [Get-GitHubRepositoryCommitSignatureProtection](Get-GitHubRepositoryCommitSignatureProtection.md) | Get-GHRepositoryCommitSignatureProtection | GET | `/repos/{owner}/{repo}/branches/{branch}/protection/required_signatures` | Get commit signature protection |
| [Get-GitHubRepositoryPullRequestReviewProtection](Get-GitHubRepositoryPullRequestReviewProtection.md) | Get-GHRepositoryPullRequestReviewProtection | GET | `/repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews` | Get pull request review protection |
| [Get-GitHubRepositoryStatusChecksProtection](Get-GitHubRepositoryStatusChecksProtection.md) | Get-GHRepositoryStatusChecksProtection | GET | `/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks` | Get status checks protection |
| [Get-GitHubRepositoryTeamsWithAccessToProtectedBranch](Get-GitHubRepositoryTeamsWithAccessToProtectedBranch.md) | Get-GHRepositoryTeamsWithAccessToProtectedBranch | GET | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams` | Get teams with access to the protected branch |
| [Get-GitHubRepositoryUsersWithAccessToProtectedBranch](Get-GitHubRepositoryUsersWithAccessToProtectedBranch.md) | Get-GHRepositoryUsersWithAccessToProtectedBranch | GET | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users` | Get users with access to the protected branch |
| [New-GitHubRepositoryAddAppAccessRestrictions](New-GitHubRepositoryAddAppAccessRestrictions.md) | Get-GHNewRepositoryAddAppAccessRestrictions | POST | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps` | Add app access restrictions |
| [New-GitHubRepositoryAddStatusCheckContexts](New-GitHubRepositoryAddStatusCheckContexts.md) | Get-GHNewRepositoryAddStatusCheckContexts | POST | `/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts` | Add status check contexts |
| [New-GitHubRepositoryAddTeamAccessRestrictions](New-GitHubRepositoryAddTeamAccessRestrictions.md) | Get-GHNewRepositoryAddTeamAccessRestrictions | POST | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams` | Add team access restrictions |
| [New-GitHubRepositoryAddUserAccessRestrictions](New-GitHubRepositoryAddUserAccessRestrictions.md) | Get-GHNewRepositoryAddUserAccessRestrictions | POST | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users` | Add user access restrictions |
| [New-GitHubRepositoryCommitSignatureProtection](New-GitHubRepositoryCommitSignatureProtection.md) | Get-GHNewRepositoryCommitSignatureProtection | POST | `/repos/{owner}/{repo}/branches/{branch}/protection/required_signatures` | Create commit signature protection |
| [New-GitHubRepositoryMerge](New-GitHubRepositoryMerge.md) | Get-GHNewRepositoryMerge | POST | `/repos/{owner}/{repo}/merges` | Merge a branch |
| [New-GitHubRepositoryMergeUpstream](New-GitHubRepositoryMergeUpstream.md) | Get-GHNewRepositoryMergeUpstream | POST | `/repos/{owner}/{repo}/merge-upstream` | Sync a fork branch with the upstream repository |
| [New-GitHubRepositoryRenameBranch](New-GitHubRepositoryRenameBranch.md) | Get-GHNewRepositoryRenameBranch | POST | `/repos/{owner}/{repo}/branches/{branch}/rename` | Rename a branch |
| [New-GitHubRepositorySetAdminBranchProtection](New-GitHubRepositorySetAdminBranchProtection.md) | Get-GHNewRepositorySetAdminBranchProtection | POST | `/repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins` | Set admin branch protection |
| [Remove-GitHubRepositoryAccessRestrictions](Remove-GitHubRepositoryAccessRestrictions.md) | Get-GHRemoveRepositoryAccessRestrictions | DELETE | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions` | Delete access restrictions |
| [Remove-GitHubRepositoryAdminBranchProtection](Remove-GitHubRepositoryAdminBranchProtection.md) | Get-GHRemoveRepositoryAdminBranchProtection | DELETE | `/repos/{owner}/{repo}/branches/{branch}/protection/enforce_admins` | Delete admin branch protection |
| [Remove-GitHubRepositoryAppAccessRestrictions](Remove-GitHubRepositoryAppAccessRestrictions.md) | Get-GHRemoveRepositoryAppAccessRestrictions | DELETE | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps` | Remove app access restrictions |
| [Remove-GitHubRepositoryBranchProtection](Remove-GitHubRepositoryBranchProtection.md) | Get-GHRemoveRepositoryBranchProtection | DELETE | `/repos/{owner}/{repo}/branches/{branch}/protection` | Delete branch protection |
| [Remove-GitHubRepositoryCommitSignatureProtection](Remove-GitHubRepositoryCommitSignatureProtection.md) | Get-GHRemoveRepositoryCommitSignatureProtection | DELETE | `/repos/{owner}/{repo}/branches/{branch}/protection/required_signatures` | Delete commit signature protection |
| [Remove-GitHubRepositoryPullRequestReviewProtection](Remove-GitHubRepositoryPullRequestReviewProtection.md) | Get-GHRemoveRepositoryPullRequestReviewProtection | DELETE | `/repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews` | Delete pull request review protection |
| [Remove-GitHubRepositoryStatusCheckContexts](Remove-GitHubRepositoryStatusCheckContexts.md) | Get-GHRemoveRepositoryStatusCheckContexts | DELETE | `/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts` | Remove status check contexts |
| [Remove-GitHubRepositoryStatusCheckProtection](Remove-GitHubRepositoryStatusCheckProtection.md) | Get-GHRemoveRepositoryStatusCheckProtection | DELETE | `/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks` | Remove status check protection |
| [Remove-GitHubRepositoryTeamAccessRestrictions](Remove-GitHubRepositoryTeamAccessRestrictions.md) | Get-GHRemoveRepositoryTeamAccessRestrictions | DELETE | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams` | Remove team access restrictions |
| [Remove-GitHubRepositoryUserAccessRestrictions](Remove-GitHubRepositoryUserAccessRestrictions.md) | Get-GHRemoveRepositoryUserAccessRestrictions | DELETE | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users` | Remove user access restrictions |
| [Set-GitHubRepositoryAppAccessRestrictions](Set-GitHubRepositoryAppAccessRestrictions.md) | Get-GHSetRepositoryAppAccessRestrictions | PUT | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps` | Set app access restrictions |
| [Set-GitHubRepositoryBranchProtection](Set-GitHubRepositoryBranchProtection.md) | Get-GHSetRepositoryBranchProtection | PUT | `/repos/{owner}/{repo}/branches/{branch}/protection` | Update branch protection |
| [Set-GitHubRepositoryPullRequestReviewProtection](Set-GitHubRepositoryPullRequestReviewProtection.md) | Get-GHSetRepositoryPullRequestReviewProtection | PATCH | `/repos/{owner}/{repo}/branches/{branch}/protection/required_pull_request_reviews` | Update pull request review protection |
| [Set-GitHubRepositoryStatusCheckContexts](Set-GitHubRepositoryStatusCheckContexts.md) | Get-GHSetRepositoryStatusCheckContexts | PUT | `/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks/contexts` | Set status check contexts |
| [Set-GitHubRepositoryStatusCheckProtection](Set-GitHubRepositoryStatusCheckProtection.md) | Get-GHSetRepositoryStatusCheckProtection | PATCH | `/repos/{owner}/{repo}/branches/{branch}/protection/required_status_checks` | Update status check protection |
| [Set-GitHubRepositoryTeamAccessRestrictions](Set-GitHubRepositoryTeamAccessRestrictions.md) | Get-GHSetRepositoryTeamAccessRestrictions | PUT | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/teams` | Set team access restrictions |
| [Set-GitHubRepositoryUserAccessRestrictions](Set-GitHubRepositoryUserAccessRestrictions.md) | Get-GHSetRepositoryUserAccessRestrictions | PUT | `/repos/{owner}/{repo}/branches/{branch}/protection/restrictions/users` | Set user access restrictions |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
