---
title: Billing
parent: Commands
has_children: true
nav_order: 7
---

# Billing

{: .highlight }
13 commands (DELETE 1, GET 10, PATCH 1, POST 1). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubBillingAllBudgetsOrg](Get-GitHubBillingAllBudgetsOrg.md) | Get-GHBillingAllBudgetsOrg | GET | `/organizations/{org}/settings/billing/budgets` | Get all budgets for an organization |
| [Get-GitHubBillingBudgetOrg](Get-GitHubBillingBudgetOrg.md) | Get-GHBillingBudgetOrg | GET | `/organizations/{org}/settings/billing/budgets/{budget_id}` | Get a budget by ID for an organization |
| [Get-GitHubBillingGithubBillingAiCreditUsageReportOrg](Get-GitHubBillingGithubBillingAiCreditUsageReportOrg.md) | Get-GHBillingGithubBillingAiCreditUsageReportOrg | GET | `/organizations/{org}/settings/billing/ai_credit/usage` | Get billing AI credit usage report for an organization |
| [Get-GitHubBillingGithubBillingAiCreditUsageReportUser](Get-GitHubBillingGithubBillingAiCreditUsageReportUser.md) | Get-GHBillingGithubBillingAiCreditUsageReportUser | GET | `/users/{username}/settings/billing/ai_credit/usage` | Get billing AI credit usage report for a user |
| [Get-GitHubBillingGithubBillingPremiumRequestUsageReportOrg](Get-GitHubBillingGithubBillingPremiumRequestUsageReportOrg.md) | Get-GHBillingGithubBillingPremiumRequestUsageReportOrg | GET | `/organizations/{org}/settings/billing/premium_request/usage` | Get billing premium request usage report for an organization |
| [Get-GitHubBillingGithubBillingPremiumRequestUsageReportUser](Get-GitHubBillingGithubBillingPremiumRequestUsageReportUser.md) | Get-GHBillingGithubBillingPremiumRequestUsageReportUser | GET | `/users/{username}/settings/billing/premium_request/usage` | Get billing premium request usage report for a user |
| [Get-GitHubBillingGithubBillingUsageReportOrg](Get-GitHubBillingGithubBillingUsageReportOrg.md) | Get-GHBillingGithubBillingUsageReportOrg | GET | `/organizations/{org}/settings/billing/usage` | Get billing usage report for an organization |
| [Get-GitHubBillingGithubBillingUsageReportUser](Get-GitHubBillingGithubBillingUsageReportUser.md) | Get-GHBillingGithubBillingUsageReportUser | GET | `/users/{username}/settings/billing/usage` | Get billing usage report for a user |
| [Get-GitHubBillingGithubBillingUsageSummaryReportOrg](Get-GitHubBillingGithubBillingUsageSummaryReportOrg.md) | Get-GHBillingGithubBillingUsageSummaryReportOrg | GET | `/organizations/{org}/settings/billing/usage/summary` | Get billing usage summary for an organization |
| [Get-GitHubBillingGithubBillingUsageSummaryReportUser](Get-GitHubBillingGithubBillingUsageSummaryReportUser.md) | Get-GHBillingGithubBillingUsageSummaryReportUser | GET | `/users/{username}/settings/billing/usage/summary` | Get billing usage summary for a user |
| [New-GitHubBillingOrganizationBudget](New-GitHubBillingOrganizationBudget.md) | Get-GHNewBillingOrganizationBudget | POST | `/organizations/{org}/settings/billing/budgets` | Create a budget for an organization |
| [Remove-GitHubBillingBudgetOrg](Remove-GitHubBillingBudgetOrg.md) | Get-GHRemoveBillingBudgetOrg | DELETE | `/organizations/{org}/settings/billing/budgets/{budget_id}` | Delete a budget for an organization |
| [Set-GitHubBillingBudgetOrg](Set-GitHubBillingBudgetOrg.md) | Get-GHSetBillingBudgetOrg | PATCH | `/organizations/{org}/settings/billing/budgets/{budget_id}` | Update a budget for an organization |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
