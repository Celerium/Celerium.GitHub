---
title: Activity
parent: Commands
has_children: true
nav_order: 2
---

# Activity

{: .highlight }
34 commands (DELETE 4, GET 24, PATCH 1, PUT 5). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser](Get-GitHubActivityCheckRepoIsStarredByAuthenticatedUser.md) | Get-GHActivityCheckRepoIsStarredByAuthenticatedUser | GET | `/user/starred/{owner}/{repo}` | Check if a repository is starred by the authenticated user |
| [Get-GitHubActivityEventsForAuthenticatedUser](Get-GitHubActivityEventsForAuthenticatedUser.md) | Get-GHActivityEventsForAuthenticatedUser | GET | `/users/{username}/events` | List events for the authenticated user |
| [Get-GitHubActivityFeeds](Get-GitHubActivityFeeds.md) | Get-GHActivityFeeds | GET | `/feeds` | Get feeds |
| [Get-GitHubActivityNotificationsForAuthenticatedUser](Get-GitHubActivityNotificationsForAuthenticatedUser.md) | Get-GHActivityNotificationsForAuthenticatedUser | GET | `/notifications` | List notifications for the authenticated user |
| [Get-GitHubActivityOrgEventsForAuthenticatedUser](Get-GitHubActivityOrgEventsForAuthenticatedUser.md) | Get-GHActivityOrgEventsForAuthenticatedUser | GET | `/users/{username}/events/orgs/{org}` | List organization events for the authenticated user |
| [Get-GitHubActivityPublicEvents](Get-GitHubActivityPublicEvents.md) | Get-GHActivityPublicEvents | GET | `/events` | List public events |
| [Get-GitHubActivityPublicEventsForRepoNetwork](Get-GitHubActivityPublicEventsForRepoNetwork.md) | Get-GHActivityPublicEventsForRepoNetwork | GET | `/networks/{owner}/{repo}/events` | List public events for a network of repositories |
| [Get-GitHubActivityPublicEventsForUser](Get-GitHubActivityPublicEventsForUser.md) | Get-GHActivityPublicEventsForUser | GET | `/users/{username}/events/public` | List public events for a user |
| [Get-GitHubActivityPublicOrgEvents](Get-GitHubActivityPublicOrgEvents.md) | Get-GHActivityPublicOrgEvents | GET | `/orgs/{org}/events` | List public organization events |
| [Get-GitHubActivityReceivedEventsForUser](Get-GitHubActivityReceivedEventsForUser.md) | Get-GHActivityReceivedEventsForUser | GET | `/users/{username}/received_events` | List events received by the authenticated user |
| [Get-GitHubActivityReceivedPublicEventsForUser](Get-GitHubActivityReceivedPublicEventsForUser.md) | Get-GHActivityReceivedPublicEventsForUser | GET | `/users/{username}/received_events/public` | List public events received by a user |
| [Get-GitHubActivityRepoEvents](Get-GitHubActivityRepoEvents.md) | Get-GHActivityRepoEvents | GET | `/repos/{owner}/{repo}/events` | List repository events |
| [Get-GitHubActivityRepoNotificationsForAuthenticatedUser](Get-GitHubActivityRepoNotificationsForAuthenticatedUser.md) | Get-GHActivityRepoNotificationsForAuthenticatedUser | GET | `/repos/{owner}/{repo}/notifications` | List repository notifications for the authenticated user |
| [Get-GitHubActivityRepoSubscription](Get-GitHubActivityRepoSubscription.md) | Get-GHActivityRepoSubscription | GET | `/repos/{owner}/{repo}/subscription` | Get a repository subscription |
| [Get-GitHubActivityReposStarredByAuthenticatedUser](Get-GitHubActivityReposStarredByAuthenticatedUser.md) | Get-GHActivityReposStarredByAuthenticatedUser | GET | `/user/starred` | List repositories starred by the authenticated user |
| [Get-GitHubActivityReposStarredByUser](Get-GitHubActivityReposStarredByUser.md) | Get-GHActivityReposStarredByUser | GET | `/users/{username}/starred` | List repositories starred by a user |
| [Get-GitHubActivityReposWatchedByUser](Get-GitHubActivityReposWatchedByUser.md) | Get-GHActivityReposWatchedByUser | GET | `/users/{username}/subscriptions` | List repositories watched by a user |
| [Get-GitHubActivityStargazerCountForRepo](Get-GitHubActivityStargazerCountForRepo.md) | Get-GHActivityStargazerCountForRepo | GET | `/repos/{owner}/{repo}/stargazers/count` | Get stargazer count |
| [Get-GitHubActivityStargazerHistoryForRepo](Get-GitHubActivityStargazerHistoryForRepo.md) | Get-GHActivityStargazerHistoryForRepo | GET | `/repos/{owner}/{repo}/stargazers/history` | Get repository star history |
| [Get-GitHubActivityStargazersForRepo](Get-GitHubActivityStargazersForRepo.md) | Get-GHActivityStargazersForRepo | GET | `/repos/{owner}/{repo}/stargazers` | List stargazers |
| [Get-GitHubActivityThread](Get-GitHubActivityThread.md) | Get-GHActivityThread | GET | `/notifications/threads/{thread_id}` | Get a thread |
| [Get-GitHubActivityThreadSubscriptionForAuthenticatedUser](Get-GitHubActivityThreadSubscriptionForAuthenticatedUser.md) | Get-GHActivityThreadSubscriptionForAuthenticatedUser | GET | `/notifications/threads/{thread_id}/subscription` | Get a thread subscription for the authenticated user |
| [Get-GitHubActivityWatchedReposForAuthenticatedUser](Get-GitHubActivityWatchedReposForAuthenticatedUser.md) | Get-GHActivityWatchedReposForAuthenticatedUser | GET | `/user/subscriptions` | List repositories watched by the authenticated user |
| [Get-GitHubActivityWatchersForRepo](Get-GitHubActivityWatchersForRepo.md) | Get-GHActivityWatchersForRepo | GET | `/repos/{owner}/{repo}/subscribers` | List watchers |
| [Remove-GitHubActivityMarkThreadAsDone](Remove-GitHubActivityMarkThreadAsDone.md) | Get-GHRemoveActivityMarkThreadAsDone | DELETE | `/notifications/threads/{thread_id}` | Mark a thread as done |
| [Remove-GitHubActivityRepoSubscription](Remove-GitHubActivityRepoSubscription.md) | Get-GHRemoveActivityRepoSubscription | DELETE | `/repos/{owner}/{repo}/subscription` | Delete a repository subscription |
| [Remove-GitHubActivityThreadSubscription](Remove-GitHubActivityThreadSubscription.md) | Get-GHRemoveActivityThreadSubscription | DELETE | `/notifications/threads/{thread_id}/subscription` | Delete a thread subscription |
| [Remove-GitHubActivityUnstarRepoForAuthenticatedUser](Remove-GitHubActivityUnstarRepoForAuthenticatedUser.md) | Get-GHRemoveActivityUnstarRepoForAuthenticatedUser | DELETE | `/user/starred/{owner}/{repo}` | Unstar a repository for the authenticated user |
| [Set-GitHubActivityMarkNotificationsAsRead](Set-GitHubActivityMarkNotificationsAsRead.md) | Get-GHSetActivityMarkNotificationsAsRead | PUT | `/notifications` | Mark notifications as read |
| [Set-GitHubActivityMarkRepoNotificationsAsRead](Set-GitHubActivityMarkRepoNotificationsAsRead.md) | Get-GHSetActivityMarkRepoNotificationsAsRead | PUT | `/repos/{owner}/{repo}/notifications` | Mark repository notifications as read |
| [Set-GitHubActivityMarkThreadAsRead](Set-GitHubActivityMarkThreadAsRead.md) | Get-GHSetActivityMarkThreadAsRead | PATCH | `/notifications/threads/{thread_id}` | Mark a thread as read |
| [Set-GitHubActivityRepoSubscription](Set-GitHubActivityRepoSubscription.md) | Get-GHSetActivityRepoSubscription | PUT | `/repos/{owner}/{repo}/subscription` | Set a repository subscription |
| [Set-GitHubActivityStarRepoForAuthenticatedUser](Set-GitHubActivityStarRepoForAuthenticatedUser.md) | Get-GHSetActivityStarRepoForAuthenticatedUser | PUT | `/user/starred/{owner}/{repo}` | Star a repository for the authenticated user |
| [Set-GitHubActivityThreadSubscription](Set-GitHubActivityThreadSubscription.md) | Get-GHSetActivityThreadSubscription | PUT | `/notifications/threads/{thread_id}/subscription` | Set a thread subscription |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
