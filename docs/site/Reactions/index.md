---
title: Reactions
parent: Commands
has_children: true
nav_order: 45
---

# Reactions

{: .highlight }
15 commands (DELETE 5, GET 5, POST 5). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubReactionForCommitComment](Get-GitHubReactionForCommitComment.md) | Get-GHReactionForCommitComment | GET | `/repos/{owner}/{repo}/comments/{comment_id}/reactions` | List reactions for a commit comment |
| [Get-GitHubReactionForIssue](Get-GitHubReactionForIssue.md) | Get-GHReactionForIssue | GET | `/repos/{owner}/{repo}/issues/{issue_number}/reactions` | List reactions for an issue |
| [Get-GitHubReactionForIssueComment](Get-GitHubReactionForIssueComment.md) | Get-GHReactionForIssueComment | GET | `/repos/{owner}/{repo}/issues/comments/{comment_id}/reactions` | List reactions for an issue comment |
| [Get-GitHubReactionForPullRequestReviewComment](Get-GitHubReactionForPullRequestReviewComment.md) | Get-GHReactionForPullRequestReviewComment | GET | `/repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions` | List reactions for a pull request review comment |
| [Get-GitHubReactionForRelease](Get-GitHubReactionForRelease.md) | Get-GHReactionForRelease | GET | `/repos/{owner}/{repo}/releases/{release_id}/reactions` | List reactions for a release |
| [New-GitHubReactionForCommitComment](New-GitHubReactionForCommitComment.md) | Get-GHNewReactionForCommitComment | POST | `/repos/{owner}/{repo}/comments/{comment_id}/reactions` | Create reaction for a commit comment |
| [New-GitHubReactionForIssue](New-GitHubReactionForIssue.md) | Get-GHNewReactionForIssue | POST | `/repos/{owner}/{repo}/issues/{issue_number}/reactions` | Create reaction for an issue |
| [New-GitHubReactionForIssueComment](New-GitHubReactionForIssueComment.md) | Get-GHNewReactionForIssueComment | POST | `/repos/{owner}/{repo}/issues/comments/{comment_id}/reactions` | Create reaction for an issue comment |
| [New-GitHubReactionForPullRequestReviewComment](New-GitHubReactionForPullRequestReviewComment.md) | Get-GHNewReactionForPullRequestReviewComment | POST | `/repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions` | Create reaction for a pull request review comment |
| [New-GitHubReactionForRelease](New-GitHubReactionForRelease.md) | Get-GHNewReactionForRelease | POST | `/repos/{owner}/{repo}/releases/{release_id}/reactions` | Create reaction for a release |
| [Remove-GitHubReactionForCommitComment](Remove-GitHubReactionForCommitComment.md) | Get-GHRemoveReactionForCommitComment | DELETE | `/repos/{owner}/{repo}/comments/{comment_id}/reactions/{reaction_id}` | Delete a commit comment reaction |
| [Remove-GitHubReactionForIssue](Remove-GitHubReactionForIssue.md) | Get-GHRemoveReactionForIssue | DELETE | `/repos/{owner}/{repo}/issues/{issue_number}/reactions/{reaction_id}` | Delete an issue reaction |
| [Remove-GitHubReactionForIssueComment](Remove-GitHubReactionForIssueComment.md) | Get-GHRemoveReactionForIssueComment | DELETE | `/repos/{owner}/{repo}/issues/comments/{comment_id}/reactions/{reaction_id}` | Delete an issue comment reaction |
| [Remove-GitHubReactionForPullRequestComment](Remove-GitHubReactionForPullRequestComment.md) | Get-GHRemoveReactionForPullRequestComment | DELETE | `/repos/{owner}/{repo}/pulls/comments/{comment_id}/reactions/{reaction_id}` | Delete a pull request comment reaction |
| [Remove-GitHubReactionForRelease](Remove-GitHubReactionForRelease.md) | Get-GHRemoveReactionForRelease | DELETE | `/repos/{owner}/{repo}/releases/{release_id}/reactions/{reaction_id}` | Delete a release reaction |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
