---
title: AgentAutomations
parent: Commands
has_children: true
nav_order: 3
---

# AgentAutomations

{: .highlight }
12 commands (DELETE 1, GET 8, PATCH 1, POST 2). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubAgentAutomationAutomationRevision](Get-GitHubAgentAutomationAutomationRevision.md) | Get-GHAgentAutomationAutomationRevision | GET | `/agents/repos/{owner}/{repo}/automations/{automation_id}/revisions/{revision_id}` | Get an automation revision |
| [Get-GitHubAgentAutomationAutomationRevisions](Get-GitHubAgentAutomationAutomationRevisions.md) | Get-GHAgentAutomationAutomationRevisions | GET | `/agents/repos/{owner}/{repo}/automations/{automation_id}/revisions` | List revisions for an automation |
| [Get-GitHubAgentAutomationAutomations](Get-GitHubAgentAutomationAutomations.md) | Get-GHAgentAutomationAutomations | GET | `/agents/automations` | List automations for user |
| [Get-GitHubAgentAutomationAvailableRepoAutomationTools](Get-GitHubAgentAutomationAvailableRepoAutomationTools.md) | Get-GHAgentAutomationAvailableRepoAutomationTools | GET | `/agents/repos/{owner}/{repo}/automations/available-tools` | List available automation tools for a repository |
| [Get-GitHubAgentAutomationAvailableRepoAutomationTriggers](Get-GitHubAgentAutomationAvailableRepoAutomationTriggers.md) | Get-GHAgentAutomationAvailableRepoAutomationTriggers | GET | `/agents/repos/{owner}/{repo}/automations/available-triggers` | List available automation triggers for a repository |
| [Get-GitHubAgentAutomationRepoAutomation](Get-GitHubAgentAutomationRepoAutomation.md) | Get-GHAgentAutomationRepoAutomation | GET | `/agents/repos/{owner}/{repo}/automations/{automation_id}` | Get an automation |
| [Get-GitHubAgentAutomationRepoAutomationTasks](Get-GitHubAgentAutomationRepoAutomationTasks.md) | Get-GHAgentAutomationRepoAutomationTasks | GET | `/agents/repos/{owner}/{repo}/automations/{automation_id}/tasks` | List tasks for an automation in a repository |
| [Get-GitHubAgentAutomationRepoAutomations](Get-GitHubAgentAutomationRepoAutomations.md) | Get-GHAgentAutomationRepoAutomations | GET | `/agents/repos/{owner}/{repo}/automations` | List automations for a repository |
| [New-GitHubAgentAutomationRepoAutomation](New-GitHubAgentAutomationRepoAutomation.md) | Get-GHNewAgentAutomationRepoAutomation | POST | `/agents/repos/{owner}/{repo}/automations` | Create an automation for a repository |
| [New-GitHubAgentAutomationRepoAutomationTask](New-GitHubAgentAutomationRepoAutomationTask.md) | Get-GHNewAgentAutomationRepoAutomationTask | POST | `/agents/repos/{owner}/{repo}/automations/{automation_id}/tasks` | Run an automation |
| [Remove-GitHubAgentAutomationRepoAutomation](Remove-GitHubAgentAutomationRepoAutomation.md) | Get-GHRemoveAgentAutomationRepoAutomation | DELETE | `/agents/repos/{owner}/{repo}/automations/{automation_id}` | Delete an automation |
| [Set-GitHubAgentAutomationEditRepoAutomation](Set-GitHubAgentAutomationEditRepoAutomation.md) | Get-GHSetAgentAutomationEditRepoAutomation | PATCH | `/agents/repos/{owner}/{repo}/automations/{automation_id}` | Update an automation |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
