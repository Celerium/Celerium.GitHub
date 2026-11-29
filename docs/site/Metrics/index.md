---
title: Metrics
parent: Commands
has_children: true
nav_order: 36
---

# Metrics

{: .highlight }
10 commands (GET 10). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubRepositoryClones](Get-GitHubRepositoryClones.md) | Get-GHRepositoryClones | GET | `/repos/{owner}/{repo}/traffic/clones` | Get repository clones |
| [Get-GitHubRepositoryCodeFrequencyStats](Get-GitHubRepositoryCodeFrequencyStats.md) | Get-GHRepositoryCodeFrequencyStats | GET | `/repos/{owner}/{repo}/stats/code_frequency` | Get the weekly commit activity |
| [Get-GitHubRepositoryCommitActivityStats](Get-GitHubRepositoryCommitActivityStats.md) | Get-GHRepositoryCommitActivityStats | GET | `/repos/{owner}/{repo}/stats/commit_activity` | Get the last year of commit activity |
| [Get-GitHubRepositoryCommunityProfileMetrics](Get-GitHubRepositoryCommunityProfileMetrics.md) | Get-GHRepositoryCommunityProfileMetrics | GET | `/repos/{owner}/{repo}/community/profile` | Get community profile metrics |
| [Get-GitHubRepositoryContributorsStats](Get-GitHubRepositoryContributorsStats.md) | Get-GHRepositoryContributorsStats | GET | `/repos/{owner}/{repo}/stats/contributors` | Get all contributor commit activity |
| [Get-GitHubRepositoryParticipationStats](Get-GitHubRepositoryParticipationStats.md) | Get-GHRepositoryParticipationStats | GET | `/repos/{owner}/{repo}/stats/participation` | Get the weekly commit count |
| [Get-GitHubRepositoryPunchCardStats](Get-GitHubRepositoryPunchCardStats.md) | Get-GHRepositoryPunchCardStats | GET | `/repos/{owner}/{repo}/stats/punch_card` | Get the hourly commit count for each day |
| [Get-GitHubRepositoryTopPaths](Get-GitHubRepositoryTopPaths.md) | Get-GHRepositoryTopPaths | GET | `/repos/{owner}/{repo}/traffic/popular/paths` | Get top referral paths |
| [Get-GitHubRepositoryTopReferrers](Get-GitHubRepositoryTopReferrers.md) | Get-GHRepositoryTopReferrers | GET | `/repos/{owner}/{repo}/traffic/popular/referrers` | Get top referral sources |
| [Get-GitHubRepositoryViews](Get-GitHubRepositoryViews.md) | Get-GHRepositoryViews | GET | `/repos/{owner}/{repo}/traffic/views` | Get page views |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
