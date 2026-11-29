---
title: Migrations
parent: Commands
has_children: true
nav_order: 37
---

# Migrations

{: .highlight }
22 commands (DELETE 5, GET 11, PATCH 3, POST 2, PUT 1). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubMigrationArchiveForAuthenticatedUser](Get-GitHubMigrationArchiveForAuthenticatedUser.md) | Get-GHMigrationArchiveForAuthenticatedUser | GET | `/user/migrations/{migration_id}/archive` | Download a user migration archive |
| [Get-GitHubMigrationCommitAuthors](Get-GitHubMigrationCommitAuthors.md) | Get-GHMigrationCommitAuthors | GET | `/repos/{owner}/{repo}/import/authors` | Get commit authors |
| [Get-GitHubMigrationDownloadArchiveForOrg](Get-GitHubMigrationDownloadArchiveForOrg.md) | Get-GHMigrationDownloadArchiveForOrg | GET | `/orgs/{org}/migrations/{migration_id}/archive` | Download an organization migration archive |
| [Get-GitHubMigrationForAuthenticatedUser](Get-GitHubMigrationForAuthenticatedUser.md) | Get-GHMigrationForAuthenticatedUser | GET | `/user/migrations` | List user migrations |
| [Get-GitHubMigrationForOrg](Get-GitHubMigrationForOrg.md) | Get-GHMigrationForOrg | GET | `/orgs/{org}/migrations` | List organization migrations |
| [Get-GitHubMigrationImportStatus](Get-GitHubMigrationImportStatus.md) | Get-GHMigrationImportStatus | GET | `/repos/{owner}/{repo}/import` | Get an import status |
| [Get-GitHubMigrationLargeFiles](Get-GitHubMigrationLargeFiles.md) | Get-GHMigrationLargeFiles | GET | `/repos/{owner}/{repo}/import/large_files` | Get large files |
| [Get-GitHubMigrationReposForAuthenticatedUser](Get-GitHubMigrationReposForAuthenticatedUser.md) | Get-GHMigrationReposForAuthenticatedUser | GET | `/user/migrations/{migration_id}/repositories` | List repositories for a user migration |
| [Get-GitHubMigrationReposForOrg](Get-GitHubMigrationReposForOrg.md) | Get-GHMigrationReposForOrg | GET | `/orgs/{org}/migrations/{migration_id}/repositories` | List repositories in an organization migration |
| [Get-GitHubMigrationStatusForAuthenticatedUser](Get-GitHubMigrationStatusForAuthenticatedUser.md) | Get-GHMigrationStatusForAuthenticatedUser | GET | `/user/migrations/{migration_id}` | Get a user migration status |
| [Get-GitHubMigrationStatusForOrg](Get-GitHubMigrationStatusForOrg.md) | Get-GHMigrationStatusForOrg | GET | `/orgs/{org}/migrations/{migration_id}` | Get an organization migration status |
| [New-GitHubMigrationStartForAuthenticatedUser](New-GitHubMigrationStartForAuthenticatedUser.md) | Get-GHNewMigrationStartForAuthenticatedUser | POST | `/user/migrations` | Start a user migration |
| [New-GitHubMigrationStartForOrg](New-GitHubMigrationStartForOrg.md) | Get-GHNewMigrationStartForOrg | POST | `/orgs/{org}/migrations` | Start an organization migration |
| [Remove-GitHubMigrationArchiveForAuthenticatedUser](Remove-GitHubMigrationArchiveForAuthenticatedUser.md) | Get-GHRemoveMigrationArchiveForAuthenticatedUser | DELETE | `/user/migrations/{migration_id}/archive` | Delete a user migration archive |
| [Remove-GitHubMigrationArchiveForOrg](Remove-GitHubMigrationArchiveForOrg.md) | Get-GHRemoveMigrationArchiveForOrg | DELETE | `/orgs/{org}/migrations/{migration_id}/archive` | Delete an organization migration archive |
| [Remove-GitHubMigrationCancelImport](Remove-GitHubMigrationCancelImport.md) | Get-GHRemoveMigrationCancelImport | DELETE | `/repos/{owner}/{repo}/import` | Cancel an import |
| [Remove-GitHubMigrationUnlockRepoForAuthenticatedUser](Remove-GitHubMigrationUnlockRepoForAuthenticatedUser.md) | Get-GHRemoveMigrationUnlockRepoForAuthenticatedUser | DELETE | `/user/migrations/{migration_id}/repos/{repo_name}/lock` | Unlock a user repository |
| [Remove-GitHubMigrationUnlockRepoForOrg](Remove-GitHubMigrationUnlockRepoForOrg.md) | Get-GHRemoveMigrationUnlockRepoForOrg | DELETE | `/orgs/{org}/migrations/{migration_id}/repos/{repo_name}/lock` | Unlock an organization repository |
| [Set-GitHubMigrationImport](Set-GitHubMigrationImport.md) | Get-GHSetMigrationImport | PATCH | `/repos/{owner}/{repo}/import` | Update an import |
| [Set-GitHubMigrationLfsPreference](Set-GitHubMigrationLfsPreference.md) | Get-GHSetMigrationLfsPreference | PATCH | `/repos/{owner}/{repo}/import/lfs` | Update Git LFS preference |
| [Set-GitHubMigrationMapCommitAuthor](Set-GitHubMigrationMapCommitAuthor.md) | Get-GHSetMigrationMapCommitAuthor | PATCH | `/repos/{owner}/{repo}/import/authors/{author_id}` | Map a commit author |
| [Set-GitHubMigrationStartImport](Set-GitHubMigrationStartImport.md) | Get-GHSetMigrationStartImport | PUT | `/repos/{owner}/{repo}/import` | Start an import |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
