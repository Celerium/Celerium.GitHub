---
title: Issues
parent: Commands
has_children: true
nav_order: 32
---

# Issues

{: .highlight }
66 commands (DELETE 13, GET 30, PATCH 6, POST 13, PUT 4). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubIssue](Get-GitHubIssue.md) | Get-GHIssue | GET | `/repos/{owner}/{repo}/issues/{issue_number}` | Get an issue |
| [Get-GitHubIssueArtifact](Get-GitHubIssueArtifact.md) | Get-GHIssueArtifact | GET | `/repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}` | Get an issue artifact |
| [Get-GitHubIssueArtifacts](Get-GitHubIssueArtifacts.md) | Get-GHIssueArtifacts | GET | `/repos/{owner}/{repo}/issues/{issue_number}/artifacts` | List issue artifacts |
| [Get-GitHubIssueAssignees](Get-GitHubIssueAssignees.md) | Get-GHIssueAssignees | GET | `/repos/{owner}/{repo}/assignees` | List assignees |
| [Get-GitHubIssueCheckUserCanBeAssigned](Get-GitHubIssueCheckUserCanBeAssigned.md) | Get-GHIssueCheckUserCanBeAssigned | GET | `/repos/{owner}/{repo}/assignees/{assignee}` | Check if a user can be assigned |
| [Get-GitHubIssueCheckUserCanBeAssignedToIssue](Get-GitHubIssueCheckUserCanBeAssignedToIssue.md) | Get-GHIssueCheckUserCanBeAssignedToIssue | GET | `/repos/{owner}/{repo}/issues/{issue_number}/assignees/{assignee}` | Check if a user can be assigned to a issue |
| [Get-GitHubIssueComment](Get-GitHubIssueComment.md) | Get-GHIssueComment | GET | `/repos/{owner}/{repo}/issues/comments/{comment_id}` | Get an issue comment |
| [Get-GitHubIssueComments](Get-GitHubIssueComments.md) | Get-GHIssueComments | GET | `/repos/{owner}/{repo}/issues/{issue_number}/comments` | List issue comments |
| [Get-GitHubIssueCommentsForRepo](Get-GitHubIssueCommentsForRepo.md) | Get-GHIssueCommentsForRepo | GET | `/repos/{owner}/{repo}/issues/comments` | List issue comments for a repository |
| [Get-GitHubIssueDependenciesBlockedBy](Get-GitHubIssueDependenciesBlockedBy.md) | Get-GHIssueDependenciesBlockedBy | GET | `/repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by` | List dependencies an issue is blocked by |
| [Get-GitHubIssueDependenciesBlocking](Get-GitHubIssueDependenciesBlocking.md) | Get-GHIssueDependenciesBlocking | GET | `/repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocking` | List dependencies an issue is blocking |
| [Get-GitHubIssueEvent](Get-GitHubIssueEvent.md) | Get-GHIssueEvent | GET | `/repos/{owner}/{repo}/issues/events/{event_id}` | Get an issue event |
| [Get-GitHubIssueEvents](Get-GitHubIssueEvents.md) | Get-GHIssueEvents | GET | `/repos/{owner}/{repo}/issues/{issue_number}/events` | List issue events |
| [Get-GitHubIssueEventsForRepo](Get-GitHubIssueEventsForRepo.md) | Get-GHIssueEventsForRepo | GET | `/repos/{owner}/{repo}/issues/events` | List issue events for a repository |
| [Get-GitHubIssueEventsForTimeline](Get-GitHubIssueEventsForTimeline.md) | Get-GHIssueEventsForTimeline | GET | `/repos/{owner}/{repo}/issues/{issue_number}/timeline` | List timeline events for an issue |
| [Get-GitHubIssueFieldValuesForIssue](Get-GitHubIssueFieldValuesForIssue.md) | Get-GHIssueFieldValuesForIssue | GET | `/repos/{owner}/{repo}/issues/{issue_number}/issue-field-values` | List issue field values for an issue |
| [Get-GitHubIssueForAuthenticatedUser](Get-GitHubIssueForAuthenticatedUser.md) | Get-GHIssueForAuthenticatedUser | GET | `/user/issues` | List user account issues assigned to the authenticated user |
| [Get-GitHubIssueForOrg](Get-GitHubIssueForOrg.md) | Get-GHIssueForOrg | GET | `/orgs/{org}/issues` | List organization issues assigned to the authenticated user |
| [Get-GitHubIssueForRepo](Get-GitHubIssueForRepo.md) | Get-GHIssueForRepo | GET | `/repos/{owner}/{repo}/issues` | List repository issues |
| [Get-GitHubIssueLabel](Get-GitHubIssueLabel.md) | Get-GHIssueLabel | GET | `/repos/{owner}/{repo}/labels/{name}` | Get a label |
| [Get-GitHubIssueLabelsForMilestone](Get-GitHubIssueLabelsForMilestone.md) | Get-GHIssueLabelsForMilestone | GET | `/repos/{owner}/{repo}/milestones/{milestone_number}/labels` | List labels for issues in a milestone |
| [Get-GitHubIssueLabelsForRepo](Get-GitHubIssueLabelsForRepo.md) | Get-GHIssueLabelsForRepo | GET | `/repos/{owner}/{repo}/labels` | List labels for a repository |
| [Get-GitHubIssueLabelsOnIssue](Get-GitHubIssueLabelsOnIssue.md) | Get-GHIssueLabelsOnIssue | GET | `/repos/{owner}/{repo}/issues/{issue_number}/labels` | List labels for an issue |
| [Get-GitHubIssueList](Get-GitHubIssueList.md) | Get-GHIssueList | GET | `/issues` | List issues assigned to the authenticated user |
| [Get-GitHubIssueMilestone](Get-GitHubIssueMilestone.md) | Get-GHIssueMilestone | GET | `/repos/{owner}/{repo}/milestones/{milestone_number}` | Get a milestone |
| [Get-GitHubIssueMilestones](Get-GitHubIssueMilestones.md) | Get-GHIssueMilestones | GET | `/repos/{owner}/{repo}/milestones` | List milestones |
| [Get-GitHubIssueParent](Get-GitHubIssueParent.md) | Get-GHIssueParent | GET | `/repos/{owner}/{repo}/issues/{issue_number}/parent` | Get parent issue |
| [Get-GitHubIssueRelatesTo](Get-GitHubIssueRelatesTo.md) | Get-GHIssueRelatesTo | GET | `/repos/{owner}/{repo}/issues/{issue_number}/relates_to` | List issues related to an issue |
| [Get-GitHubIssueSubIssues](Get-GitHubIssueSubIssues.md) | Get-GHIssueSubIssues | GET | `/repos/{owner}/{repo}/issues/{issue_number}/sub_issues` | List sub-issues |
| [Get-GitHubIssueSuggestions](Get-GitHubIssueSuggestions.md) | Get-GHIssueSuggestions | GET | `/repos/{owner}/{repo}/issues/{issue_number}/suggestions` | List issue suggestions |
| [New-GitHubIssue](New-GitHubIssue.md) | Get-GHNewIssue | POST | `/repos/{owner}/{repo}/issues` | Create an issue |
| [New-GitHubIssueAddAssignees](New-GitHubIssueAddAssignees.md) | Get-GHNewIssueAddAssignees | POST | `/repos/{owner}/{repo}/issues/{issue_number}/assignees` | Add assignees to an issue |
| [New-GitHubIssueAddBlockedByDependency](New-GitHubIssueAddBlockedByDependency.md) | Get-GHNewIssueAddBlockedByDependency | POST | `/repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by` | Add a dependency an issue is blocked by |
| [New-GitHubIssueAddIssueFieldValues](New-GitHubIssueAddIssueFieldValues.md) | Get-GHNewIssueAddIssueFieldValues | POST | `/repos/{owner}/{repo}/issues/{issue_number}/issue-field-values` | Add issue field values to an issue |
| [New-GitHubIssueAddLabels](New-GitHubIssueAddLabels.md) | Get-GHNewIssueAddLabels | POST | `/repos/{owner}/{repo}/issues/{issue_number}/labels` | Add labels to an issue |
| [New-GitHubIssueAddRelatesTo](New-GitHubIssueAddRelatesTo.md) | Get-GHNewIssueAddRelatesTo | POST | `/repos/{owner}/{repo}/issues/{issue_number}/relates_to` | Add a related issue |
| [New-GitHubIssueAddSubIssue](New-GitHubIssueAddSubIssue.md) | Get-GHNewIssueAddSubIssue | POST | `/repos/{owner}/{repo}/issues/{issue_number}/sub_issues` | Add sub-issue |
| [New-GitHubIssueApproveSuggestion](New-GitHubIssueApproveSuggestion.md) | Get-GHNewIssueApproveSuggestion | POST | `/repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/approve` | Approve an issue suggestion |
| [New-GitHubIssueArtifact](New-GitHubIssueArtifact.md) | Get-GHNewIssueArtifact | POST | `/repos/{owner}/{repo}/issues/{issue_number}/artifacts` | Create an issue artifact |
| [New-GitHubIssueComment](New-GitHubIssueComment.md) | Get-GHNewIssueComment | POST | `/repos/{owner}/{repo}/issues/{issue_number}/comments` | Create an issue comment |
| [New-GitHubIssueDismissSuggestion](New-GitHubIssueDismissSuggestion.md) | Get-GHNewIssueDismissSuggestion | POST | `/repos/{owner}/{repo}/issues/{issue_number}/suggestions/{suggestion_id}/dismiss` | Dismiss an issue suggestion |
| [New-GitHubIssueLabel](New-GitHubIssueLabel.md) | Get-GHNewIssueLabel | POST | `/repos/{owner}/{repo}/labels` | Create a label |
| [New-GitHubIssueMilestone](New-GitHubIssueMilestone.md) | Get-GHNewIssueMilestone | POST | `/repos/{owner}/{repo}/milestones` | Create a milestone |
| [Remove-GitHubIssueAllLabels](Remove-GitHubIssueAllLabels.md) | Get-GHRemoveIssueAllLabels | DELETE | `/repos/{owner}/{repo}/issues/{issue_number}/labels` | Remove all labels from an issue |
| [Remove-GitHubIssueArtifact](Remove-GitHubIssueArtifact.md) | Get-GHRemoveIssueArtifact | DELETE | `/repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}` | Delete an issue artifact |
| [Remove-GitHubIssueAssignees](Remove-GitHubIssueAssignees.md) | Get-GHRemoveIssueAssignees | DELETE | `/repos/{owner}/{repo}/issues/{issue_number}/assignees` | Remove assignees from an issue |
| [Remove-GitHubIssueComment](Remove-GitHubIssueComment.md) | Get-GHRemoveIssueComment | DELETE | `/repos/{owner}/{repo}/issues/comments/{comment_id}` | Delete an issue comment |
| [Remove-GitHubIssueDependencyBlockedBy](Remove-GitHubIssueDependencyBlockedBy.md) | Get-GHRemoveIssueDependencyBlockedBy | DELETE | `/repos/{owner}/{repo}/issues/{issue_number}/dependencies/blocked_by/{issue_id}` | Remove dependency an issue is blocked by |
| [Remove-GitHubIssueFieldValue](Remove-GitHubIssueFieldValue.md) | Get-GHRemoveIssueFieldValue | DELETE | `/repos/{owner}/{repo}/issues/{issue_number}/issue-field-values/{issue_field_id}` | Delete an issue field value from an issue |
| [Remove-GitHubIssueLabel](Remove-GitHubIssueLabel.md) | Get-GHRemoveIssueLabel | DELETE | `/repos/{owner}/{repo}/labels/{name}` | Delete a label |
| [Remove-GitHubIssueLabelFromIssue](Remove-GitHubIssueLabelFromIssue.md) | Get-GHRemoveIssueLabelFromIssue | DELETE | `/repos/{owner}/{repo}/issues/{issue_number}/labels/{name}` | Remove a label from an issue |
| [Remove-GitHubIssueMilestone](Remove-GitHubIssueMilestone.md) | Get-GHRemoveIssueMilestone | DELETE | `/repos/{owner}/{repo}/milestones/{milestone_number}` | Delete a milestone |
| [Remove-GitHubIssueRelatesTo](Remove-GitHubIssueRelatesTo.md) | Get-GHRemoveIssueRelatesTo | DELETE | `/repos/{owner}/{repo}/issues/{issue_number}/relates_to/{issue_id}` | Remove a related issue |
| [Remove-GitHubIssueSubIssue](Remove-GitHubIssueSubIssue.md) | Get-GHRemoveIssueSubIssue | DELETE | `/repos/{owner}/{repo}/issues/{issue_number}/sub_issue` | Remove sub-issue |
| [Remove-GitHubIssueUnlock](Remove-GitHubIssueUnlock.md) | Get-GHRemoveIssueUnlock | DELETE | `/repos/{owner}/{repo}/issues/{issue_number}/lock` | Unlock an issue |
| [Remove-GitHubIssueUnpinComment](Remove-GitHubIssueUnpinComment.md) | Get-GHRemoveIssueUnpinComment | DELETE | `/repos/{owner}/{repo}/issues/comments/{comment_id}/pin` | Unpin an issue comment |
| [Set-GitHubIssue](Set-GitHubIssue.md) | Get-GHSetIssue | PATCH | `/repos/{owner}/{repo}/issues/{issue_number}` | Update an issue |
| [Set-GitHubIssueArtifact](Set-GitHubIssueArtifact.md) | Get-GHSetIssueArtifact | PATCH | `/repos/{owner}/{repo}/issues/{issue_number}/artifacts/{artifact_number}` | Update an issue artifact |
| [Set-GitHubIssueComment](Set-GitHubIssueComment.md) | Get-GHSetIssueComment | PATCH | `/repos/{owner}/{repo}/issues/comments/{comment_id}` | Update an issue comment |
| [Set-GitHubIssueFieldValues](Set-GitHubIssueFieldValues.md) | Get-GHSetIssueFieldValues | PUT | `/repos/{owner}/{repo}/issues/{issue_number}/issue-field-values` | Set issue field values for an issue |
| [Set-GitHubIssueLabel](Set-GitHubIssueLabel.md) | Get-GHSetIssueLabel | PATCH | `/repos/{owner}/{repo}/labels/{name}` | Update a label |
| [Set-GitHubIssueLabels](Set-GitHubIssueLabels.md) | Get-GHSetIssueLabels | PUT | `/repos/{owner}/{repo}/issues/{issue_number}/labels` | Set labels for an issue |
| [Set-GitHubIssueLock](Set-GitHubIssueLock.md) | Get-GHSetIssueLock | PUT | `/repos/{owner}/{repo}/issues/{issue_number}/lock` | Lock an issue |
| [Set-GitHubIssueMilestone](Set-GitHubIssueMilestone.md) | Get-GHSetIssueMilestone | PATCH | `/repos/{owner}/{repo}/milestones/{milestone_number}` | Update a milestone |
| [Set-GitHubIssuePinComment](Set-GitHubIssuePinComment.md) | Get-GHSetIssuePinComment | PUT | `/repos/{owner}/{repo}/issues/comments/{comment_id}/pin` | Pin an issue comment |
| [Set-GitHubIssueReprioritizeSubIssue](Set-GitHubIssueReprioritizeSubIssue.md) | Get-GHSetIssueReprioritizeSubIssue | PATCH | `/repos/{owner}/{repo}/issues/{issue_number}/sub_issues/priority` | Reprioritize sub-issue |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
