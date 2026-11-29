---
title: Repos
parent: Commands
has_children: true
nav_order: 47
---

# Repos

{: .highlight }
74 commands (DELETE 9, GET 41, PATCH 4, POST 13, PUT 7). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubRepository](Get-GitHubRepository.md) | Get-GHRepository | GET | `/repos/{owner}/{repo}` | Get a repository |
| [Get-GitHubRepositoryActivities](Get-GitHubRepositoryActivities.md) | Get-GHRepositoryActivities | GET | `/repos/{owner}/{repo}/activity` | List repository activities |
| [Get-GitHubRepositoryAllTopics](Get-GitHubRepositoryAllTopics.md) | Get-GHRepositoryAllTopics | GET | `/repos/{owner}/{repo}/topics` | Get all repository topics |
| [Get-GitHubRepositoryAttestations](Get-GitHubRepositoryAttestations.md) | Get-GHRepositoryAttestations | GET | `/repos/{owner}/{repo}/attestations/{subject_digest}` | List attestations |
| [Get-GitHubRepositoryAutolink](Get-GitHubRepositoryAutolink.md) | Get-GHRepositoryAutolink | GET | `/repos/{owner}/{repo}/autolinks/{autolink_id}` | Get an autolink reference of a repository |
| [Get-GitHubRepositoryAutolinks](Get-GitHubRepositoryAutolinks.md) | Get-GHRepositoryAutolinks | GET | `/repos/{owner}/{repo}/autolinks` | Get all autolinks of a repository |
| [Get-GitHubRepositoryBranchRules](Get-GitHubRepositoryBranchRules.md) | Get-GHRepositoryBranchRules | GET | `/repos/{owner}/{repo}/rules/branches/{branch}` | Get rules for a branch |
| [Get-GitHubRepositoryCheckAutomatedSecurityFixes](Get-GitHubRepositoryCheckAutomatedSecurityFixes.md) | Get-GHRepositoryCheckAutomatedSecurityFixes | GET | `/repos/{owner}/{repo}/automated-security-fixes` | Check if Dependabot security updates are enabled for a repository |
| [Get-GitHubRepositoryCheckImmutableReleases](Get-GitHubRepositoryCheckImmutableReleases.md) | Get-GHRepositoryCheckImmutableReleases | GET | `/repos/{owner}/{repo}/immutable-releases` | Check if immutable releases are enabled for a repository |
| [Get-GitHubRepositoryCheckPrivateVulnerabilityReporting](Get-GitHubRepositoryCheckPrivateVulnerabilityReporting.md) | Get-GHRepositoryCheckPrivateVulnerabilityReporting | GET | `/repos/{owner}/{repo}/private-vulnerability-reporting` | Check if private vulnerability reporting is enabled for a repository |
| [Get-GitHubRepositoryCheckVulnerabilityAlerts](Get-GitHubRepositoryCheckVulnerabilityAlerts.md) | Get-GHRepositoryCheckVulnerabilityAlerts | GET | `/repos/{owner}/{repo}/vulnerability-alerts` | Check if vulnerability alerts are enabled for a repository |
| [Get-GitHubRepositoryCodeownersErrors](Get-GitHubRepositoryCodeownersErrors.md) | Get-GHRepositoryCodeownersErrors | GET | `/repos/{owner}/{repo}/codeowners/errors` | List CODEOWNERS errors |
| [Get-GitHubRepositoryContent](Get-GitHubRepositoryContent.md) | Get-GHRepositoryContent | GET | `/repos/{owner}/{repo}/contents/{path}` | Get repository content |
| [Get-GitHubRepositoryContributors](Get-GitHubRepositoryContributors.md) | Get-GHRepositoryContributors | GET | `/repos/{owner}/{repo}/contributors` | List repository contributors |
| [Get-GitHubRepositoryCustomPropertiesForReposGetRepositoryValues](Get-GitHubRepositoryCustomPropertiesForReposGetRepositoryValues.md) | Get-GHRepositoryCustomPropertiesForReposGetRepositoryValues | GET | `/repos/{owner}/{repo}/properties/values` | Get all custom property values for a repository |
| [Get-GitHubRepositoryDownloadTarballArchive](Get-GitHubRepositoryDownloadTarballArchive.md) | Get-GHRepositoryDownloadTarballArchive | GET | `/repos/{owner}/{repo}/tarball/{ref}` | Download a repository archive (tar) |
| [Get-GitHubRepositoryDownloadZipballArchive](Get-GitHubRepositoryDownloadZipballArchive.md) | Get-GHRepositoryDownloadZipballArchive | GET | `/repos/{owner}/{repo}/zipball/{ref}` | Download a repository archive (zip) |
| [Get-GitHubRepositoryForAuthenticatedUser](Get-GitHubRepositoryForAuthenticatedUser.md) | Get-GHRepositoryForAuthenticatedUser | GET | `/user/repos` | List repositories for the authenticated user |
| [Get-GitHubRepositoryForOrg](Get-GitHubRepositoryForOrg.md) | Get-GHRepositoryForOrg | GET | `/orgs/{org}/repos` | List organization repositories |
| [Get-GitHubRepositoryForUser](Get-GitHubRepositoryForUser.md) | Get-GHRepositoryForUser | GET | `/users/{username}/repos` | List repositories for a user |
| [Get-GitHubRepositoryForks](Get-GitHubRepositoryForks.md) | Get-GHRepositoryForks | GET | `/repos/{owner}/{repo}/forks` | List forks |
| [Get-GitHubRepositoryHashAlgorithm](Get-GitHubRepositoryHashAlgorithm.md) | Get-GHRepositoryHashAlgorithm | GET | `/repos/{owner}/{repo}/hash-algorithm` | Get the hash algorithm for a repository |
| [Get-GitHubRepositoryIssueTypes](Get-GitHubRepositoryIssueTypes.md) | Get-GHRepositoryIssueTypes | GET | `/repos/{owner}/{repo}/issue-types` | List issue types for a repository |
| [Get-GitHubRepositoryLanguages](Get-GitHubRepositoryLanguages.md) | Get-GHRepositoryLanguages | GET | `/repos/{owner}/{repo}/languages` | List repository languages |
| [Get-GitHubRepositoryPlanningStatuses](Get-GitHubRepositoryPlanningStatuses.md) | Get-GHRepositoryPlanningStatuses | GET | `/repos/{owner}/{repo}/planning-statuses` | List planning statuses for a repository |
| [Get-GitHubRepositoryPublic](Get-GitHubRepositoryPublic.md) | Get-GHRepositoryPublic | GET | `/repositories` | List public repositories |
| [Get-GitHubRepositoryReadme](Get-GitHubRepositoryReadme.md) | Get-GHRepositoryReadme | GET | `/repos/{owner}/{repo}/readme` | Get a repository README |
| [Get-GitHubRepositoryReadmeInDirectory](Get-GitHubRepositoryReadmeInDirectory.md) | Get-GHRepositoryReadmeInDirectory | GET | `/repos/{owner}/{repo}/readme/{dir}` | Get a repository README for a directory |
| [Get-GitHubRepositoryRepoRuleSuite](Get-GitHubRepositoryRepoRuleSuite.md) | Get-GHRepositoryRepoRuleSuite | GET | `/repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}` | Get a repository rule suite |
| [Get-GitHubRepositoryRepoRuleSuites](Get-GitHubRepositoryRepoRuleSuites.md) | Get-GHRepositoryRepoRuleSuites | GET | `/repos/{owner}/{repo}/rulesets/rule-suites` | List repository rule suites |
| [Get-GitHubRepositoryRepoRuleset](Get-GitHubRepositoryRepoRuleset.md) | Get-GHRepositoryRepoRuleset | GET | `/repos/{owner}/{repo}/rulesets/{ruleset_id}` | Get a repository ruleset |
| [Get-GitHubRepositoryRepoRulesetHistory](Get-GitHubRepositoryRepoRulesetHistory.md) | Get-GHRepositoryRepoRulesetHistory | GET | `/repos/{owner}/{repo}/rulesets/{ruleset_id}/history` | Get repository ruleset history |
| [Get-GitHubRepositoryRepoRulesetVersion](Get-GitHubRepositoryRepoRulesetVersion.md) | Get-GHRepositoryRepoRulesetVersion | GET | `/repos/{owner}/{repo}/rulesets/{ruleset_id}/history/{version_id}` | Get repository ruleset version |
| [Get-GitHubRepositoryRepoRulesets](Get-GitHubRepositoryRepoRulesets.md) | Get-GHRepositoryRepoRulesets | GET | `/repos/{owner}/{repo}/rulesets` | Get all repository rulesets |
| [Get-GitHubRepositoryTags](Get-GitHubRepositoryTags.md) | Get-GHRepositoryTags | GET | `/repos/{owner}/{repo}/tags` | List repository tags |
| [Get-GitHubRepositoryTeams](Get-GitHubRepositoryTeams.md) | Get-GHRepositoryTeams | GET | `/repos/{owner}/{repo}/teams` | List repository teams |
| [Get-GitHubRepositoryWebhook](Get-GitHubRepositoryWebhook.md) | Get-GHRepositoryWebhook | GET | `/repos/{owner}/{repo}/hooks/{hook_id}` | Get a repository webhook |
| [Get-GitHubRepositoryWebhookConfigForRepo](Get-GitHubRepositoryWebhookConfigForRepo.md) | Get-GHRepositoryWebhookConfigForRepo | GET | `/repos/{owner}/{repo}/hooks/{hook_id}/config` | Get a webhook configuration for a repository |
| [Get-GitHubRepositoryWebhookDeliveries](Get-GitHubRepositoryWebhookDeliveries.md) | Get-GHRepositoryWebhookDeliveries | GET | `/repos/{owner}/{repo}/hooks/{hook_id}/deliveries` | List deliveries for a repository webhook |
| [Get-GitHubRepositoryWebhookDelivery](Get-GitHubRepositoryWebhookDelivery.md) | Get-GHRepositoryWebhookDelivery | GET | `/repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}` | Get a delivery for a repository webhook |
| [Get-GitHubRepositoryWebhooks](Get-GitHubRepositoryWebhooks.md) | Get-GHRepositoryWebhooks | GET | `/repos/{owner}/{repo}/hooks` | List repository webhooks |
| [New-GitHubRepositoryAttestation](New-GitHubRepositoryAttestation.md) | Get-GHNewRepositoryAttestation | POST | `/repos/{owner}/{repo}/attestations` | Create an attestation |
| [New-GitHubRepositoryAutolink](New-GitHubRepositoryAutolink.md) | Get-GHNewRepositoryAutolink | POST | `/repos/{owner}/{repo}/autolinks` | Create an autolink reference for a repository |
| [New-GitHubRepositoryDispatchEvent](New-GitHubRepositoryDispatchEvent.md) | Get-GHNewRepositoryDispatchEvent | POST | `/repos/{owner}/{repo}/dispatches` | Create a repository dispatch event |
| [New-GitHubRepositoryForAuthenticatedUser](New-GitHubRepositoryForAuthenticatedUser.md) | Get-GHNewRepositoryForAuthenticatedUser | POST | `/user/repos` | Create a repository for the authenticated user |
| [New-GitHubRepositoryFork](New-GitHubRepositoryFork.md) | Get-GHNewRepositoryFork | POST | `/repos/{owner}/{repo}/forks` | Create a fork |
| [New-GitHubRepositoryInOrg](New-GitHubRepositoryInOrg.md) | Get-GHNewRepositoryInOrg | POST | `/orgs/{org}/repos` | Create an organization repository |
| [New-GitHubRepositoryPingWebhook](New-GitHubRepositoryPingWebhook.md) | Get-GHNewRepositoryPingWebhook | POST | `/repos/{owner}/{repo}/hooks/{hook_id}/pings` | Ping a repository webhook |
| [New-GitHubRepositoryRedeliverWebhookDelivery](New-GitHubRepositoryRedeliverWebhookDelivery.md) | Get-GHNewRepositoryRedeliverWebhookDelivery | POST | `/repos/{owner}/{repo}/hooks/{hook_id}/deliveries/{delivery_id}/attempts` | Redeliver a delivery for a repository webhook |
| [New-GitHubRepositoryRepoRuleset](New-GitHubRepositoryRepoRuleset.md) | Get-GHNewRepositoryRepoRuleset | POST | `/repos/{owner}/{repo}/rulesets` | Create a repository ruleset |
| [New-GitHubRepositoryTestPushWebhook](New-GitHubRepositoryTestPushWebhook.md) | Get-GHNewRepositoryTestPushWebhook | POST | `/repos/{owner}/{repo}/hooks/{hook_id}/tests` | Test the push repository webhook |
| [New-GitHubRepositoryTransfer](New-GitHubRepositoryTransfer.md) | Get-GHNewRepositoryTransfer | POST | `/repos/{owner}/{repo}/transfer` | Transfer a repository |
| [New-GitHubRepositoryUsingTemplate](New-GitHubRepositoryUsingTemplate.md) | Get-GHNewRepositoryUsingTemplate | POST | `/repos/{template_owner}/{template_repo}/generate` | Create a repository using a template |
| [New-GitHubRepositoryWebhook](New-GitHubRepositoryWebhook.md) | Get-GHNewRepositoryWebhook | POST | `/repos/{owner}/{repo}/hooks` | Create a repository webhook |
| [Remove-GitHubRepository](Remove-GitHubRepository.md) | Get-GHRemoveRepository | DELETE | `/repos/{owner}/{repo}` | Delete a repository |
| [Remove-GitHubRepositoryAutolink](Remove-GitHubRepositoryAutolink.md) | Get-GHRemoveRepositoryAutolink | DELETE | `/repos/{owner}/{repo}/autolinks/{autolink_id}` | Delete an autolink reference from a repository |
| [Remove-GitHubRepositoryDisableAutomatedSecurityFixes](Remove-GitHubRepositoryDisableAutomatedSecurityFixes.md) | Get-GHRemoveRepositoryDisableAutomatedSecurityFixes | DELETE | `/repos/{owner}/{repo}/automated-security-fixes` | Disable Dependabot security updates |
| [Remove-GitHubRepositoryDisableImmutableReleases](Remove-GitHubRepositoryDisableImmutableReleases.md) | Get-GHRemoveRepositoryDisableImmutableReleases | DELETE | `/repos/{owner}/{repo}/immutable-releases` | Disable immutable releases |
| [Remove-GitHubRepositoryDisablePrivateVulnerabilityReporting](Remove-GitHubRepositoryDisablePrivateVulnerabilityReporting.md) | Get-GHRemoveRepositoryDisablePrivateVulnerabilityReporting | DELETE | `/repos/{owner}/{repo}/private-vulnerability-reporting` | Disable private vulnerability reporting for a repository |
| [Remove-GitHubRepositoryDisableVulnerabilityAlerts](Remove-GitHubRepositoryDisableVulnerabilityAlerts.md) | Get-GHRemoveRepositoryDisableVulnerabilityAlerts | DELETE | `/repos/{owner}/{repo}/vulnerability-alerts` | Disable vulnerability alerts |
| [Remove-GitHubRepositoryFile](Remove-GitHubRepositoryFile.md) | Get-GHRemoveRepositoryFile | DELETE | `/repos/{owner}/{repo}/contents/{path}` | Delete a file |
| [Remove-GitHubRepositoryRepoRuleset](Remove-GitHubRepositoryRepoRuleset.md) | Get-GHRemoveRepositoryRepoRuleset | DELETE | `/repos/{owner}/{repo}/rulesets/{ruleset_id}` | Delete a repository ruleset |
| [Remove-GitHubRepositoryWebhook](Remove-GitHubRepositoryWebhook.md) | Get-GHRemoveRepositoryWebhook | DELETE | `/repos/{owner}/{repo}/hooks/{hook_id}` | Delete a repository webhook |
| [Set-GitHubRepository](Set-GitHubRepository.md) | Get-GHSetRepository | PATCH | `/repos/{owner}/{repo}` | Update a repository |
| [Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues](Set-GitHubRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues.md) | Get-GHSetRepositoryCustomPropertiesForReposCreateOrUpdateRepositoryValues | PATCH | `/repos/{owner}/{repo}/properties/values` | Create or update custom property values for a repository |
| [Set-GitHubRepositoryEnableAutomatedSecurityFixes](Set-GitHubRepositoryEnableAutomatedSecurityFixes.md) | Get-GHSetRepositoryEnableAutomatedSecurityFixes | PUT | `/repos/{owner}/{repo}/automated-security-fixes` | Enable Dependabot security updates |
| [Set-GitHubRepositoryEnableImmutableReleases](Set-GitHubRepositoryEnableImmutableReleases.md) | Get-GHSetRepositoryEnableImmutableReleases | PUT | `/repos/{owner}/{repo}/immutable-releases` | Enable immutable releases |
| [Set-GitHubRepositoryEnablePrivateVulnerabilityReporting](Set-GitHubRepositoryEnablePrivateVulnerabilityReporting.md) | Get-GHSetRepositoryEnablePrivateVulnerabilityReporting | PUT | `/repos/{owner}/{repo}/private-vulnerability-reporting` | Enable private vulnerability reporting for a repository |
| [Set-GitHubRepositoryEnableVulnerabilityAlerts](Set-GitHubRepositoryEnableVulnerabilityAlerts.md) | Get-GHSetRepositoryEnableVulnerabilityAlerts | PUT | `/repos/{owner}/{repo}/vulnerability-alerts` | Enable vulnerability alerts |
| [Set-GitHubRepositoryFileContents](Set-GitHubRepositoryFileContents.md) | Get-GHSetRepositoryFileContents | PUT | `/repos/{owner}/{repo}/contents/{path}` | Create or update file contents |
| [Set-GitHubRepositoryReplaceAllTopics](Set-GitHubRepositoryReplaceAllTopics.md) | Get-GHSetRepositoryReplaceAllTopics | PUT | `/repos/{owner}/{repo}/topics` | Replace all repository topics |
| [Set-GitHubRepositoryRepoRuleset](Set-GitHubRepositoryRepoRuleset.md) | Get-GHSetRepositoryRepoRuleset | PUT | `/repos/{owner}/{repo}/rulesets/{ruleset_id}` | Update a repository ruleset |
| [Set-GitHubRepositoryWebhook](Set-GitHubRepositoryWebhook.md) | Get-GHSetRepositoryWebhook | PATCH | `/repos/{owner}/{repo}/hooks/{hook_id}` | Update a repository webhook |
| [Set-GitHubRepositoryWebhookConfigForRepo](Set-GitHubRepositoryWebhookConfigForRepo.md) | Get-GHSetRepositoryWebhookConfigForRepo | PATCH | `/repos/{owner}/{repo}/hooks/{hook_id}/config` | Update a webhook configuration for a repository |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
