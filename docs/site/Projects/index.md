---
title: Projects
parent: Commands
has_children: true
nav_order: 42
---

# Projects

{: .highlight }
26 commands (DELETE 2, GET 14, PATCH 2, POST 8). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubProjectFieldForOrg](Get-GitHubProjectFieldForOrg.md) | Get-GHProjectFieldForOrg | GET | `/orgs/{org}/projectsV2/{project_number}/fields/{field_id}` | Get project field for organization |
| [Get-GitHubProjectFieldForUser](Get-GitHubProjectFieldForUser.md) | Get-GHProjectFieldForUser | GET | `/users/{username}/projectsV2/{project_number}/fields/{field_id}` | Get project field for user |
| [Get-GitHubProjectFieldsForOrg](Get-GitHubProjectFieldsForOrg.md) | Get-GHProjectFieldsForOrg | GET | `/orgs/{org}/projectsV2/{project_number}/fields` | List project fields for organization |
| [Get-GitHubProjectFieldsForUser](Get-GitHubProjectFieldsForUser.md) | Get-GHProjectFieldsForUser | GET | `/users/{username}/projectsV2/{project_number}/fields` | List project fields for user |
| [Get-GitHubProjectForOrg](Get-GitHubProjectForOrg.md) | Get-GHProjectForOrg | GET | `/orgs/{org}/projectsV2/{project_number}` | Get project for organization |
| [Get-GitHubProjectForOrgList](Get-GitHubProjectForOrgList.md) | Get-GHProjectForOrgList | GET | `/orgs/{org}/projectsV2` | List projects for organization |
| [Get-GitHubProjectForUser](Get-GitHubProjectForUser.md) | Get-GHProjectForUser | GET | `/users/{username}/projectsV2/{project_number}` | Get project for user |
| [Get-GitHubProjectForUserList](Get-GitHubProjectForUserList.md) | Get-GHProjectForUserList | GET | `/users/{username}/projectsV2` | List projects for user |
| [Get-GitHubProjectItemsForOrg](Get-GitHubProjectItemsForOrg.md) | Get-GHProjectItemsForOrg | GET | `/orgs/{org}/projectsV2/{project_number}/items` | List items for an organization owned project |
| [Get-GitHubProjectItemsForUser](Get-GitHubProjectItemsForUser.md) | Get-GHProjectItemsForUser | GET | `/users/{username}/projectsV2/{project_number}/items` | List items for a user owned project |
| [Get-GitHubProjectOrgItem](Get-GitHubProjectOrgItem.md) | Get-GHProjectOrgItem | GET | `/orgs/{org}/projectsV2/{project_number}/items/{item_id}` | Get an item for an organization owned project |
| [Get-GitHubProjectUserItem](Get-GitHubProjectUserItem.md) | Get-GHProjectUserItem | GET | `/users/{username}/projectsV2/{project_number}/items/{item_id}` | Get an item for a user owned project |
| [Get-GitHubProjectViewItemsForOrg](Get-GitHubProjectViewItemsForOrg.md) | Get-GHProjectViewItemsForOrg | GET | `/orgs/{org}/projectsV2/{project_number}/views/{view_number}/items` | List items for an organization project view |
| [Get-GitHubProjectViewItemsForUser](Get-GitHubProjectViewItemsForUser.md) | Get-GHProjectViewItemsForUser | GET | `/users/{username}/projectsV2/{project_number}/views/{view_number}/items` | List items for a user project view |
| [New-GitHubProjectAddFieldForOrg](New-GitHubProjectAddFieldForOrg.md) | Get-GHNewProjectAddFieldForOrg | POST | `/orgs/{org}/projectsV2/{project_number}/fields` | Add a field to an organization-owned project. |
| [New-GitHubProjectAddFieldForUser](New-GitHubProjectAddFieldForUser.md) | Get-GHNewProjectAddFieldForUser | POST | `/users/{username}/projectsV2/{project_number}/fields` | Add field to user owned project |
| [New-GitHubProjectAddItemForOrg](New-GitHubProjectAddItemForOrg.md) | Get-GHNewProjectAddItemForOrg | POST | `/orgs/{org}/projectsV2/{project_number}/items` | Add item to organization owned project |
| [New-GitHubProjectAddItemForUser](New-GitHubProjectAddItemForUser.md) | Get-GHNewProjectAddItemForUser | POST | `/users/{username}/projectsV2/{project_number}/items` | Add item to user owned project |
| [New-GitHubProjectDraftItemForAuthenticatedUser](New-GitHubProjectDraftItemForAuthenticatedUser.md) | Get-GHNewProjectDraftItemForAuthenticatedUser | POST | `/user/{user_id}/projectsV2/{project_number}/drafts` | Create draft item for user owned project |
| [New-GitHubProjectDraftItemForOrg](New-GitHubProjectDraftItemForOrg.md) | Get-GHNewProjectDraftItemForOrg | POST | `/orgs/{org}/projectsV2/{project_number}/drafts` | Create draft item for organization owned project |
| [New-GitHubProjectViewForOrg](New-GitHubProjectViewForOrg.md) | Get-GHNewProjectViewForOrg | POST | `/orgs/{org}/projectsV2/{project_number}/views` | Create a view for an organization-owned project |
| [New-GitHubProjectViewForUser](New-GitHubProjectViewForUser.md) | Get-GHNewProjectViewForUser | POST | `/users/{user_id}/projectsV2/{project_number}/views` | Create a view for a user-owned project |
| [Remove-GitHubProjectItemForOrg](Remove-GitHubProjectItemForOrg.md) | Get-GHRemoveProjectItemForOrg | DELETE | `/orgs/{org}/projectsV2/{project_number}/items/{item_id}` | Delete project item for organization |
| [Remove-GitHubProjectItemForUser](Remove-GitHubProjectItemForUser.md) | Get-GHRemoveProjectItemForUser | DELETE | `/users/{username}/projectsV2/{project_number}/items/{item_id}` | Delete project item for user |
| [Set-GitHubProjectItemForOrg](Set-GitHubProjectItemForOrg.md) | Get-GHSetProjectItemForOrg | PATCH | `/orgs/{org}/projectsV2/{project_number}/items/{item_id}` | Update project item for organization |
| [Set-GitHubProjectItemForUser](Set-GitHubProjectItemForUser.md) | Get-GHSetProjectItemForUser | PATCH | `/users/{username}/projectsV2/{project_number}/items/{item_id}` | Update project item for user |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
