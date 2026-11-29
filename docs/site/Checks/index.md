---
title: Checks
parent: Commands
has_children: true
nav_order: 10
---

# Checks

{: .highlight }
12 commands (GET 6, PATCH 2, POST 4). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubCheck](Get-GitHubCheck.md) | Get-GHCheck | GET | `/repos/{owner}/{repo}/check-runs/{check_run_id}` | Get a check run |
| [Get-GitHubCheckAnnotations](Get-GitHubCheckAnnotations.md) | Get-GHCheckAnnotations | GET | `/repos/{owner}/{repo}/check-runs/{check_run_id}/annotations` | List check run annotations |
| [Get-GitHubCheckForRef](Get-GitHubCheckForRef.md) | Get-GHCheckForRef | GET | `/repos/{owner}/{repo}/commits/{ref}/check-runs` | List check runs for a Git reference |
| [Get-GitHubCheckForSuite](Get-GitHubCheckForSuite.md) | Get-GHCheckForSuite | GET | `/repos/{owner}/{repo}/check-suites/{check_suite_id}/check-runs` | List check runs in a check suite |
| [Get-GitHubCheckSuite](Get-GitHubCheckSuite.md) | Get-GHCheckSuite | GET | `/repos/{owner}/{repo}/check-suites/{check_suite_id}` | Get a check suite |
| [Get-GitHubCheckSuitesForRef](Get-GitHubCheckSuitesForRef.md) | Get-GHCheckSuitesForRef | GET | `/repos/{owner}/{repo}/commits/{ref}/check-suites` | List check suites for a Git reference |
| [New-GitHubCheck](New-GitHubCheck.md) | Get-GHNewCheck | POST | `/repos/{owner}/{repo}/check-runs` | Create a check run |
| [New-GitHubCheckRerequestRun](New-GitHubCheckRerequestRun.md) | Get-GHNewCheckRerequestRun | POST | `/repos/{owner}/{repo}/check-runs/{check_run_id}/rerequest` | Rerequest a check run |
| [New-GitHubCheckRerequestSuite](New-GitHubCheckRerequestSuite.md) | Get-GHNewCheckRerequestSuite | POST | `/repos/{owner}/{repo}/check-suites/{check_suite_id}/rerequest` | Rerequest a check suite |
| [New-GitHubCheckSuite](New-GitHubCheckSuite.md) | Get-GHNewCheckSuite | POST | `/repos/{owner}/{repo}/check-suites` | Create a check suite |
| [Set-GitHubCheck](Set-GitHubCheck.md) | Get-GHSetCheck | PATCH | `/repos/{owner}/{repo}/check-runs/{check_run_id}` | Update a check run |
| [Set-GitHubCheckSuitesPreferences](Set-GitHubCheckSuitesPreferences.md) | Get-GHSetCheckSuitesPreferences | PATCH | `/repos/{owner}/{repo}/check-suites/preferences` | Update repository preferences for check suites |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
