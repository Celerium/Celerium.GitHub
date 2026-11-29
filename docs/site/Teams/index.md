---
title: Teams
parent: Commands
has_children: true
nav_order: 51
---

# Teams

{: .highlight }
32 commands (DELETE 7, GET 17, PATCH 2, POST 1, PUT 5). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubTeam](Get-GitHubTeam.md) | Get-GHTeam | GET | `/orgs/{org}/teams` | List teams |
| [Get-GitHubTeamByName](Get-GitHubTeamByName.md) | Get-GHTeamByName | GET | `/orgs/{org}/teams/{team_slug}` | Get a team by name |
| [Get-GitHubTeamCheckPermissionsForRepoInOrg](Get-GitHubTeamCheckPermissionsForRepoInOrg.md) | Get-GHTeamCheckPermissionsForRepoInOrg | GET | `/orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}` | Check team permissions for a repository |
| [Get-GitHubTeamCheckPermissionsForRepoLegacy](Get-GitHubTeamCheckPermissionsForRepoLegacy.md) | Get-GHTeamCheckPermissionsForRepoLegacy | GET | `/teams/{team_id}/repos/{owner}/{repo}` | Check team permissions for a repository (Legacy) |
| [Get-GitHubTeamChildInOrg](Get-GitHubTeamChildInOrg.md) | Get-GHTeamChildInOrg | GET | `/orgs/{org}/teams/{team_slug}/teams` | List child teams |
| [Get-GitHubTeamChildLegacy](Get-GitHubTeamChildLegacy.md) | Get-GHTeamChildLegacy | GET | `/teams/{team_id}/teams` | List child teams (Legacy) |
| [Get-GitHubTeamForAuthenticatedUser](Get-GitHubTeamForAuthenticatedUser.md) | Get-GHTeamForAuthenticatedUser | GET | `/user/teams` | List teams for the authenticated user |
| [Get-GitHubTeamLegacy](Get-GitHubTeamLegacy.md) | Get-GHTeamLegacy | GET | `/teams/{team_id}` | Get a team (Legacy) |
| [Get-GitHubTeamMemberLegacy](Get-GitHubTeamMemberLegacy.md) | Get-GHTeamMemberLegacy | GET | `/teams/{team_id}/members/{username}` | Get team member (Legacy) |
| [Get-GitHubTeamMembersInOrg](Get-GitHubTeamMembersInOrg.md) | Get-GHTeamMembersInOrg | GET | `/orgs/{org}/teams/{team_slug}/members` | List team members |
| [Get-GitHubTeamMembersLegacy](Get-GitHubTeamMembersLegacy.md) | Get-GHTeamMembersLegacy | GET | `/teams/{team_id}/members` | List team members (Legacy) |
| [Get-GitHubTeamMembershipForUserInOrg](Get-GitHubTeamMembershipForUserInOrg.md) | Get-GHTeamMembershipForUserInOrg | GET | `/orgs/{org}/teams/{team_slug}/memberships/{username}` | Get team membership for a user |
| [Get-GitHubTeamMembershipForUserLegacy](Get-GitHubTeamMembershipForUserLegacy.md) | Get-GHTeamMembershipForUserLegacy | GET | `/teams/{team_id}/memberships/{username}` | Get team membership for a user (Legacy) |
| [Get-GitHubTeamPendingInvitationsInOrg](Get-GitHubTeamPendingInvitationsInOrg.md) | Get-GHTeamPendingInvitationsInOrg | GET | `/orgs/{org}/teams/{team_slug}/invitations` | List pending team invitations |
| [Get-GitHubTeamPendingInvitationsLegacy](Get-GitHubTeamPendingInvitationsLegacy.md) | Get-GHTeamPendingInvitationsLegacy | GET | `/teams/{team_id}/invitations` | List pending team invitations (Legacy) |
| [Get-GitHubTeamReposInOrg](Get-GitHubTeamReposInOrg.md) | Get-GHTeamReposInOrg | GET | `/orgs/{org}/teams/{team_slug}/repos` | List team repositories |
| [Get-GitHubTeamReposLegacy](Get-GitHubTeamReposLegacy.md) | Get-GHTeamReposLegacy | GET | `/teams/{team_id}/repos` | List team repositories (Legacy) |
| [New-GitHubTeam](New-GitHubTeam.md) | Get-GHNewTeam | POST | `/orgs/{org}/teams` | Create a team |
| [Remove-GitHubTeamInOrg](Remove-GitHubTeamInOrg.md) | Get-GHRemoveTeamInOrg | DELETE | `/orgs/{org}/teams/{team_slug}` | Delete a team |
| [Remove-GitHubTeamLegacy](Remove-GitHubTeamLegacy.md) | Get-GHRemoveTeamLegacy | DELETE | `/teams/{team_id}` | Delete a team (Legacy) |
| [Remove-GitHubTeamMemberLegacy](Remove-GitHubTeamMemberLegacy.md) | Get-GHRemoveTeamMemberLegacy | DELETE | `/teams/{team_id}/members/{username}` | Remove team member (Legacy) |
| [Remove-GitHubTeamMembershipForUserInOrg](Remove-GitHubTeamMembershipForUserInOrg.md) | Get-GHRemoveTeamMembershipForUserInOrg | DELETE | `/orgs/{org}/teams/{team_slug}/memberships/{username}` | Remove team membership for a user |
| [Remove-GitHubTeamMembershipForUserLegacy](Remove-GitHubTeamMembershipForUserLegacy.md) | Get-GHRemoveTeamMembershipForUserLegacy | DELETE | `/teams/{team_id}/memberships/{username}` | Remove team membership for a user (Legacy) |
| [Remove-GitHubTeamRepoInOrg](Remove-GitHubTeamRepoInOrg.md) | Get-GHRemoveTeamRepoInOrg | DELETE | `/orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}` | Remove a repository from a team |
| [Remove-GitHubTeamRepoLegacy](Remove-GitHubTeamRepoLegacy.md) | Get-GHRemoveTeamRepoLegacy | DELETE | `/teams/{team_id}/repos/{owner}/{repo}` | Remove a repository from a team (Legacy) |
| [Set-GitHubTeamAddMemberLegacy](Set-GitHubTeamAddMemberLegacy.md) | Get-GHSetTeamAddMemberLegacy | PUT | `/teams/{team_id}/members/{username}` | Add team member (Legacy) |
| [Set-GitHubTeamAddOrUpdateMembershipForUserInOrg](Set-GitHubTeamAddOrUpdateMembershipForUserInOrg.md) | Get-GHSetTeamAddOrUpdateMembershipForUserInOrg | PUT | `/orgs/{org}/teams/{team_slug}/memberships/{username}` | Add or update team membership for a user |
| [Set-GitHubTeamAddOrUpdateMembershipForUserLegacy](Set-GitHubTeamAddOrUpdateMembershipForUserLegacy.md) | Get-GHSetTeamAddOrUpdateMembershipForUserLegacy | PUT | `/teams/{team_id}/memberships/{username}` | Add or update team membership for a user (Legacy) |
| [Set-GitHubTeamAddOrUpdateRepoPermissionsInOrg](Set-GitHubTeamAddOrUpdateRepoPermissionsInOrg.md) | Get-GHSetTeamAddOrUpdateRepoPermissionsInOrg | PUT | `/orgs/{org}/teams/{team_slug}/repos/{owner}/{repo}` | Add or update team repository permissions |
| [Set-GitHubTeamAddOrUpdateRepoPermissionsLegacy](Set-GitHubTeamAddOrUpdateRepoPermissionsLegacy.md) | Get-GHSetTeamAddOrUpdateRepoPermissionsLegacy | PUT | `/teams/{team_id}/repos/{owner}/{repo}` | Add or update team repository permissions (Legacy) |
| [Set-GitHubTeamInOrg](Set-GitHubTeamInOrg.md) | Get-GHSetTeamInOrg | PATCH | `/orgs/{org}/teams/{team_slug}` | Update a team |
| [Set-GitHubTeamLegacy](Set-GitHubTeamLegacy.md) | Get-GHSetTeamLegacy | PATCH | `/teams/{team_id}` | Update a team (Legacy) |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
