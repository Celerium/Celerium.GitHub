---
title: AgentTasks
parent: Commands
has_children: true
nav_order: 4
---

# AgentTasks

{: .highlight }
5 commands (GET 4, POST 1). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubAgentTaskTaskById](Get-GitHubAgentTaskTaskById.md) | Get-GHAgentTaskTaskById | GET | `/agents/tasks/{task_id}` | Get a task by ID |
| [Get-GitHubAgentTaskTaskByRepoAndId](Get-GitHubAgentTaskTaskByRepoAndId.md) | Get-GHAgentTaskTaskByRepoAndId | GET | `/agents/repos/{owner}/{repo}/tasks/{task_id}` | Get a task by repo |
| [Get-GitHubAgentTaskTasks](Get-GitHubAgentTaskTasks.md) | Get-GHAgentTaskTasks | GET | `/agents/tasks` | List tasks |
| [Get-GitHubAgentTaskTasksForRepo](Get-GitHubAgentTaskTasksForRepo.md) | Get-GHAgentTaskTasksForRepo | GET | `/agents/repos/{owner}/{repo}/tasks` | List tasks for repository |
| [New-GitHubAgentTaskTaskInRepo](New-GitHubAgentTaskTaskInRepo.md) | Get-GHNewAgentTaskTaskInRepo | POST | `/agents/repos/{owner}/{repo}/tasks` | Start a task |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
