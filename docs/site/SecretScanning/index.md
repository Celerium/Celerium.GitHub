---
title: SecretScanning
parent: Commands
has_children: true
nav_order: 49
---

# SecretScanning

{: .highlight }
17 commands (DELETE 2, GET 8, PATCH 4, POST 3). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubSecretScanningAlert](Get-GitHubSecretScanningAlert.md) | Get-GHSecretScanningAlert | GET | `/repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}` | Get a secret scanning alert |
| [Get-GitHubSecretScanningAlertsForOrg](Get-GitHubSecretScanningAlertsForOrg.md) | Get-GHSecretScanningAlertsForOrg | GET | `/orgs/{org}/secret-scanning/alerts` | List secret scanning alerts for an organization |
| [Get-GitHubSecretScanningAlertsForRepo](Get-GitHubSecretScanningAlertsForRepo.md) | Get-GHSecretScanningAlertsForRepo | GET | `/repos/{owner}/{repo}/secret-scanning/alerts` | List secret scanning alerts for a repository |
| [Get-GitHubSecretScanningLocationsForAlert](Get-GitHubSecretScanningLocationsForAlert.md) | Get-GHSecretScanningLocationsForAlert | GET | `/repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}/locations` | List locations for a secret scanning alert |
| [Get-GitHubSecretScanningOrgCustomPatterns](Get-GitHubSecretScanningOrgCustomPatterns.md) | Get-GHSecretScanningOrgCustomPatterns | GET | `/orgs/{org}/secret-scanning/custom-patterns` | List organization custom patterns |
| [Get-GitHubSecretScanningOrgPatternConfigs](Get-GitHubSecretScanningOrgPatternConfigs.md) | Get-GHSecretScanningOrgPatternConfigs | GET | `/orgs/{org}/secret-scanning/pattern-configurations` | List organization pattern configurations |
| [Get-GitHubSecretScanningRepoCustomPatterns](Get-GitHubSecretScanningRepoCustomPatterns.md) | Get-GHSecretScanningRepoCustomPatterns | GET | `/repos/{owner}/{repo}/secret-scanning/custom-patterns` | List repository custom patterns |
| [Get-GitHubSecretScanningScanHistory](Get-GitHubSecretScanningScanHistory.md) | Get-GHSecretScanningScanHistory | GET | `/repos/{owner}/{repo}/secret-scanning/scan-history` | Get secret scanning scan history for a repository |
| [New-GitHubSecretScanningBulkCreateOrgCustomPatterns](New-GitHubSecretScanningBulkCreateOrgCustomPatterns.md) | Get-GHNewSecretScanningBulkCreateOrgCustomPatterns | POST | `/orgs/{org}/secret-scanning/custom-patterns` | Bulk create organization custom patterns |
| [New-GitHubSecretScanningBulkCreateRepoCustomPatterns](New-GitHubSecretScanningBulkCreateRepoCustomPatterns.md) | Get-GHNewSecretScanningBulkCreateRepoCustomPatterns | POST | `/repos/{owner}/{repo}/secret-scanning/custom-patterns` | Bulk create repository custom patterns |
| [New-GitHubSecretScanningPushProtectionBypass](New-GitHubSecretScanningPushProtectionBypass.md) | Get-GHNewSecretScanningPushProtectionBypass | POST | `/repos/{owner}/{repo}/secret-scanning/push-protection-bypasses` | Create a push protection bypass |
| [Remove-GitHubSecretScanningBulkDeleteOrgCustomPatterns](Remove-GitHubSecretScanningBulkDeleteOrgCustomPatterns.md) | Get-GHRemoveSecretScanningBulkDeleteOrgCustomPatterns | DELETE | `/orgs/{org}/secret-scanning/custom-patterns` | Bulk delete organization custom patterns |
| [Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns](Remove-GitHubSecretScanningBulkDeleteRepoCustomPatterns.md) | Get-GHRemoveSecretScanningBulkDeleteRepoCustomPatterns | DELETE | `/repos/{owner}/{repo}/secret-scanning/custom-patterns` | Bulk delete repository custom patterns |
| [Set-GitHubSecretScanningAlert](Set-GitHubSecretScanningAlert.md) | Get-GHSetSecretScanningAlert | PATCH | `/repos/{owner}/{repo}/secret-scanning/alerts/{alert_number}` | Update a secret scanning alert |
| [Set-GitHubSecretScanningOrgCustomPattern](Set-GitHubSecretScanningOrgCustomPattern.md) | Get-GHSetSecretScanningOrgCustomPattern | PATCH | `/orgs/{org}/secret-scanning/custom-patterns/{pattern_id}` | Update an organization custom pattern |
| [Set-GitHubSecretScanningOrgPatternConfigs](Set-GitHubSecretScanningOrgPatternConfigs.md) | Get-GHSetSecretScanningOrgPatternConfigs | PATCH | `/orgs/{org}/secret-scanning/pattern-configurations` | Update organization pattern configurations |
| [Set-GitHubSecretScanningRepoCustomPattern](Set-GitHubSecretScanningRepoCustomPattern.md) | Get-GHSetSecretScanningRepoCustomPattern | PATCH | `/repos/{owner}/{repo}/secret-scanning/custom-patterns/{pattern_id}` | Update a repository custom pattern |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
