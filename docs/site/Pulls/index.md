---
title: Pulls
parent: Commands
has_children: true
nav_order: 43
---

# Pulls

{: .highlight }
39 commands (DELETE 4, GET 16, PATCH 2, POST 11, PUT 6). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubAgentMergeEnrollment](Get-GitHubAgentMergeEnrollment.md) | Get-GHAgentMergeEnrollment | GET | `/agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge` | Get Agent Merge configuration for a pull request |
| [Get-GitHubPullRequest](Get-GitHubPullRequest.md) | Get-GHPullRequest | GET | `/repos/{owner}/{repo}/pulls/{pull_number}` | Get a pull request |
| [Get-GitHubPullRequestCheckIfMerged](Get-GitHubPullRequestCheckIfMerged.md) | Get-GHPullRequestCheckIfMerged | GET | `/repos/{owner}/{repo}/pulls/{pull_number}/merge` | Check if a pull request has been merged |
| [Get-GitHubPullRequestCommentsForReview](Get-GitHubPullRequestCommentsForReview.md) | Get-GHPullRequestCommentsForReview | GET | `/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/comments` | List comments for a pull request review |
| [Get-GitHubPullRequestCommits](Get-GitHubPullRequestCommits.md) | Get-GHPullRequestCommits | GET | `/repos/{owner}/{repo}/pulls/{pull_number}/commits` | List commits on a pull request |
| [Get-GitHubPullRequestFiles](Get-GitHubPullRequestFiles.md) | Get-GHPullRequestFiles | GET | `/repos/{owner}/{repo}/pulls/{pull_number}/files` | List pull requests files |
| [Get-GitHubPullRequestList](Get-GitHubPullRequestList.md) | Get-GHPullRequestList | GET | `/repos/{owner}/{repo}/pulls` | List pull requests |
| [Get-GitHubPullRequestMergeAsyncResult](Get-GitHubPullRequestMergeAsyncResult.md) | Get-GHPullRequestMergeAsyncResult | GET | `/repos/{owner}/{repo}/pulls/{pull_number}/merge-async/{uuid}` | Get the result of an asynchronous merge |
| [Get-GitHubPullRequestRequestedReviewers](Get-GitHubPullRequestRequestedReviewers.md) | Get-GHPullRequestRequestedReviewers | GET | `/repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers` | Get all requested reviewers for a pull request |
| [Get-GitHubPullRequestReview](Get-GitHubPullRequestReview.md) | Get-GHPullRequestReview | GET | `/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}` | Get a review for a pull request |
| [Get-GitHubPullRequestReviewComment](Get-GitHubPullRequestReviewComment.md) | Get-GHPullRequestReviewComment | GET | `/repos/{owner}/{repo}/pulls/comments/{comment_id}` | Get a review comment for a pull request |
| [Get-GitHubPullRequestReviewComments](Get-GitHubPullRequestReviewComments.md) | Get-GHPullRequestReviewComments | GET | `/repos/{owner}/{repo}/pulls/{pull_number}/comments` | List review comments on a pull request |
| [Get-GitHubPullRequestReviewCommentsForRepo](Get-GitHubPullRequestReviewCommentsForRepo.md) | Get-GHPullRequestReviewCommentsForRepo | GET | `/repos/{owner}/{repo}/pulls/comments` | List review comments in a repository |
| [Get-GitHubPullRequestReviews](Get-GitHubPullRequestReviews.md) | Get-GHPullRequestReviews | GET | `/repos/{owner}/{repo}/pulls/{pull_number}/reviews` | List reviews for a pull request |
| [Get-GitHubPullRequestStack](Get-GitHubPullRequestStack.md) | Get-GHPullRequestStack | GET | `/repos/{owner}/{repo}/stacks/{stack_number}` | Get a pull request stack |
| [Get-GitHubPullRequestStackList](Get-GitHubPullRequestStackList.md) | Get-GHPullRequestStackList | GET | `/repos/{owner}/{repo}/stacks` | List pull request stacks |
| [New-GitHubPullRequest](New-GitHubPullRequest.md) | Get-GHNewPullRequest | POST | `/repos/{owner}/{repo}/pulls` | Create a pull request |
| [New-GitHubPullRequestReplyForReviewComment](New-GitHubPullRequestReplyForReviewComment.md) | Get-GHNewPullRequestReplyForReviewComment | POST | `/repos/{owner}/{repo}/pulls/{pull_number}/comments/{comment_id}/replies` | Create a reply for a review comment |
| [New-GitHubPullRequestRequestCopilotCodeReview](New-GitHubPullRequestRequestCopilotCodeReview.md) | Get-GHNewPullRequestRequestCopilotCodeReview | POST | `/repos/{owner}/{repo}/pulls/{pull_number}/copilot-code-review` | Request a Copilot code review for a pull request |
| [New-GitHubPullRequestRequestReviewers](New-GitHubPullRequestRequestReviewers.md) | Get-GHNewPullRequestRequestReviewers | POST | `/repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers` | Request reviewers for a pull request |
| [New-GitHubPullRequestRerequestReviewers](New-GitHubPullRequestRerequestReviewers.md) | Get-GHNewPullRequestRerequestReviewers | POST | `/repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers/rerequest` | Rerequest reviewers for a pull request |
| [New-GitHubPullRequestReview](New-GitHubPullRequestReview.md) | Get-GHNewPullRequestReview | POST | `/repos/{owner}/{repo}/pulls/{pull_number}/reviews` | Create a review for a pull request |
| [New-GitHubPullRequestReviewComment](New-GitHubPullRequestReviewComment.md) | Get-GHNewPullRequestReviewComment | POST | `/repos/{owner}/{repo}/pulls/{pull_number}/comments` | Create a review comment for a pull request |
| [New-GitHubPullRequestStack](New-GitHubPullRequestStack.md) | Get-GHNewPullRequestStack | POST | `/repos/{owner}/{repo}/stacks` | Create a pull request stack |
| [New-GitHubPullRequestStackAdd](New-GitHubPullRequestStackAdd.md) | Get-GHNewPullRequestStackAdd | POST | `/repos/{owner}/{repo}/stacks/{stack_number}/add` | Add pull requests to a pull request stack |
| [New-GitHubPullRequestStackUnstack](New-GitHubPullRequestStackUnstack.md) | Get-GHNewPullRequestStackUnstack | POST | `/repos/{owner}/{repo}/stacks/{stack_number}/unstack` | Remove pull requests from a pull request stack |
| [New-GitHubPullRequestSubmitReview](New-GitHubPullRequestSubmitReview.md) | Get-GHNewPullRequestSubmitReview | POST | `/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/events` | Submit a review for a pull request |
| [Remove-GitHubAgentMergeEnrollment](Remove-GitHubAgentMergeEnrollment.md) | Get-GHRemoveAgentMergeEnrollment | DELETE | `/agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge` | Disable Agent Merge for a pull request |
| [Remove-GitHubPullRequestPendingReview](Remove-GitHubPullRequestPendingReview.md) | Get-GHRemovePullRequestPendingReview | DELETE | `/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}` | Delete a pending review for a pull request |
| [Remove-GitHubPullRequestRequestedReviewers](Remove-GitHubPullRequestRequestedReviewers.md) | Get-GHRemovePullRequestRequestedReviewers | DELETE | `/repos/{owner}/{repo}/pulls/{pull_number}/requested_reviewers` | Remove requested reviewers from a pull request |
| [Remove-GitHubPullRequestReviewComment](Remove-GitHubPullRequestReviewComment.md) | Get-GHRemovePullRequestReviewComment | DELETE | `/repos/{owner}/{repo}/pulls/comments/{comment_id}` | Delete a review comment for a pull request |
| [Set-GitHubAgentMergePutAgentMergeEnrollment](Set-GitHubAgentMergePutAgentMergeEnrollment.md) | Get-GHSetAgentMergePutAgentMergeEnrollment | PUT | `/agents/repos/{owner}/{repo}/pulls/{pull_number}/agent-merge` | Update Agent Merge configuration for a pull request |
| [Set-GitHubPullRequest](Set-GitHubPullRequest.md) | Get-GHSetPullRequest | PATCH | `/repos/{owner}/{repo}/pulls/{pull_number}` | Update a pull request |
| [Set-GitHubPullRequestBranch](Set-GitHubPullRequestBranch.md) | Get-GHSetPullRequestBranch | PUT | `/repos/{owner}/{repo}/pulls/{pull_number}/update-branch` | Update a pull request branch |
| [Set-GitHubPullRequestDismissReview](Set-GitHubPullRequestDismissReview.md) | Get-GHSetPullRequestDismissReview | PUT | `/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}/dismissals` | Dismiss a review for a pull request |
| [Set-GitHubPullRequestMerge](Set-GitHubPullRequestMerge.md) | Get-GHSetPullRequestMerge | PUT | `/repos/{owner}/{repo}/pulls/{pull_number}/merge` | Merge a pull request |
| [Set-GitHubPullRequestMergeAsync](Set-GitHubPullRequestMergeAsync.md) | Get-GHSetPullRequestMergeAsync | PUT | `/repos/{owner}/{repo}/pulls/{pull_number}/merge-async` | Merge a pull request asynchronously |
| [Set-GitHubPullRequestReview](Set-GitHubPullRequestReview.md) | Get-GHSetPullRequestReview | PUT | `/repos/{owner}/{repo}/pulls/{pull_number}/reviews/{review_id}` | Update a review for a pull request |
| [Set-GitHubPullRequestReviewComment](Set-GitHubPullRequestReviewComment.md) | Get-GHSetPullRequestReviewComment | PATCH | `/repos/{owner}/{repo}/pulls/comments/{comment_id}` | Update a review comment for a pull request |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
