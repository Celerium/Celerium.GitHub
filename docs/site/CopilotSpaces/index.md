---
title: CopilotSpaces
parent: Commands
has_children: true
nav_order: 20
---

# CopilotSpaces

{: .highlight }
28 commands (DELETE 6, GET 10, POST 6, PUT 6). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubCopilotSpaceCollaboratorsForOrg](Get-GitHubCopilotSpaceCollaboratorsForOrg.md) | Get-GHCopilotSpaceCollaboratorsForOrg | GET | `/orgs/{org}/copilot-spaces/{space_number}/collaborators` | List collaborators for an organization Copilot Space |
| [Get-GitHubCopilotSpaceCollaboratorsForUser](Get-GitHubCopilotSpaceCollaboratorsForUser.md) | Get-GHCopilotSpaceCollaboratorsForUser | GET | `/users/{username}/copilot-spaces/{space_number}/collaborators` | List collaborators for a Copilot Space for a user |
| [Get-GitHubCopilotSpaceForOrg](Get-GitHubCopilotSpaceForOrg.md) | Get-GHCopilotSpaceForOrg | GET | `/orgs/{org}/copilot-spaces/{space_number}` | Get an organization Copilot Space |
| [Get-GitHubCopilotSpaceForOrgList](Get-GitHubCopilotSpaceForOrgList.md) | Get-GHCopilotSpaceForOrgList | GET | `/orgs/{org}/copilot-spaces` | List organization Copilot Spaces |
| [Get-GitHubCopilotSpaceForUser](Get-GitHubCopilotSpaceForUser.md) | Get-GHCopilotSpaceForUser | GET | `/users/{username}/copilot-spaces/{space_number}` | Get a Copilot Space for a user |
| [Get-GitHubCopilotSpaceForUserList](Get-GitHubCopilotSpaceForUserList.md) | Get-GHCopilotSpaceForUserList | GET | `/users/{username}/copilot-spaces` | List Copilot Spaces for a user |
| [Get-GitHubCopilotSpaceResourceForOrg](Get-GitHubCopilotSpaceResourceForOrg.md) | Get-GHCopilotSpaceResourceForOrg | GET | `/orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}` | Get a resource for an organization Copilot Space |
| [Get-GitHubCopilotSpaceResourceForUser](Get-GitHubCopilotSpaceResourceForUser.md) | Get-GHCopilotSpaceResourceForUser | GET | `/users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}` | Get a resource for a Copilot Space for a user |
| [Get-GitHubCopilotSpaceResourcesForOrg](Get-GitHubCopilotSpaceResourcesForOrg.md) | Get-GHCopilotSpaceResourcesForOrg | GET | `/orgs/{org}/copilot-spaces/{space_number}/resources` | List resources for an organization Copilot Space |
| [Get-GitHubCopilotSpaceResourcesForUser](Get-GitHubCopilotSpaceResourcesForUser.md) | Get-GHCopilotSpaceResourcesForUser | GET | `/users/{username}/copilot-spaces/{space_number}/resources` | List resources for a Copilot Space for a user |
| [New-GitHubCopilotSpaceAddCollaboratorForOrg](New-GitHubCopilotSpaceAddCollaboratorForOrg.md) | Get-GHNewCopilotSpaceAddCollaboratorForOrg | POST | `/orgs/{org}/copilot-spaces/{space_number}/collaborators` | Add a collaborator to an organization Copilot Space |
| [New-GitHubCopilotSpaceAddCollaboratorForUser](New-GitHubCopilotSpaceAddCollaboratorForUser.md) | Get-GHNewCopilotSpaceAddCollaboratorForUser | POST | `/users/{username}/copilot-spaces/{space_number}/collaborators` | Add a collaborator to a Copilot Space for a user |
| [New-GitHubCopilotSpaceForOrg](New-GitHubCopilotSpaceForOrg.md) | Get-GHNewCopilotSpaceForOrg | POST | `/orgs/{org}/copilot-spaces` | Create an organization Copilot Space |
| [New-GitHubCopilotSpaceForUser](New-GitHubCopilotSpaceForUser.md) | Get-GHNewCopilotSpaceForUser | POST | `/users/{username}/copilot-spaces` | Create a Copilot Space for a user |
| [New-GitHubCopilotSpaceResourceForOrg](New-GitHubCopilotSpaceResourceForOrg.md) | Get-GHNewCopilotSpaceResourceForOrg | POST | `/orgs/{org}/copilot-spaces/{space_number}/resources` | Create a resource for an organization Copilot Space |
| [New-GitHubCopilotSpaceResourceForUser](New-GitHubCopilotSpaceResourceForUser.md) | Get-GHNewCopilotSpaceResourceForUser | POST | `/users/{username}/copilot-spaces/{space_number}/resources` | Create a resource for a Copilot Space for a user |
| [Remove-GitHubCopilotSpaceCollaboratorForOrg](Remove-GitHubCopilotSpaceCollaboratorForOrg.md) | Get-GHRemoveCopilotSpaceCollaboratorForOrg | DELETE | `/orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}` | Remove a collaborator from an organization Copilot Space |
| [Remove-GitHubCopilotSpaceCollaboratorForUser](Remove-GitHubCopilotSpaceCollaboratorForUser.md) | Get-GHRemoveCopilotSpaceCollaboratorForUser | DELETE | `/users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}` | Remove a collaborator from a Copilot Space for a user |
| [Remove-GitHubCopilotSpaceForOrg](Remove-GitHubCopilotSpaceForOrg.md) | Get-GHRemoveCopilotSpaceForOrg | DELETE | `/orgs/{org}/copilot-spaces/{space_number}` | Delete an organization Copilot Space |
| [Remove-GitHubCopilotSpaceForUser](Remove-GitHubCopilotSpaceForUser.md) | Get-GHRemoveCopilotSpaceForUser | DELETE | `/users/{username}/copilot-spaces/{space_number}` | Delete a Copilot Space for a user |
| [Remove-GitHubCopilotSpaceResourceForOrg](Remove-GitHubCopilotSpaceResourceForOrg.md) | Get-GHRemoveCopilotSpaceResourceForOrg | DELETE | `/orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}` | Delete a resource from an organization Copilot Space |
| [Remove-GitHubCopilotSpaceResourceForUser](Remove-GitHubCopilotSpaceResourceForUser.md) | Get-GHRemoveCopilotSpaceResourceForUser | DELETE | `/users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}` | Delete a resource from a Copilot Space for a user |
| [Set-GitHubCopilotSpaceCollaboratorForOrg](Set-GitHubCopilotSpaceCollaboratorForOrg.md) | Get-GHSetCopilotSpaceCollaboratorForOrg | PUT | `/orgs/{org}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}` | Set a collaborator role for an organization Copilot Space |
| [Set-GitHubCopilotSpaceCollaboratorForUser](Set-GitHubCopilotSpaceCollaboratorForUser.md) | Get-GHSetCopilotSpaceCollaboratorForUser | PUT | `/users/{username}/copilot-spaces/{space_number}/collaborators/{actor_type}/{actor_identifier}` | Set a collaborator role for a Copilot Space for a user |
| [Set-GitHubCopilotSpaceForOrg](Set-GitHubCopilotSpaceForOrg.md) | Get-GHSetCopilotSpaceForOrg | PUT | `/orgs/{org}/copilot-spaces/{space_number}` | Set an organization Copilot Space |
| [Set-GitHubCopilotSpaceForUser](Set-GitHubCopilotSpaceForUser.md) | Get-GHSetCopilotSpaceForUser | PUT | `/users/{username}/copilot-spaces/{space_number}` | Set a Copilot Space for a user |
| [Set-GitHubCopilotSpaceResourceForOrg](Set-GitHubCopilotSpaceResourceForOrg.md) | Get-GHSetCopilotSpaceResourceForOrg | PUT | `/orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}` | Set a resource for an organization Copilot Space |
| [Set-GitHubCopilotSpaceResourceForUser](Set-GitHubCopilotSpaceResourceForUser.md) | Get-GHSetCopilotSpaceResourceForUser | PUT | `/users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}` | Set a resource for a Copilot Space for a user |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
