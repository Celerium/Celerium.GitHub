---
title: Packages
parent: Commands
has_children: true
nav_order: 39
---

# Packages

{: .highlight }
27 commands (DELETE 6, GET 15, POST 6). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubPackageAllPackageVersionsForPackageOwnedByAuthenticatedUser](Get-GitHubPackageAllPackageVersionsForPackageOwnedByAuthenticatedUser.md) | Get-GHPackageAllPackageVersionsForPackageOwnedByAuthenticatedUser | GET | `/user/packages/{package_type}/{package_name}/versions` | List package versions for a package owned by the authenticated user |
| [Get-GitHubPackageAllPackageVersionsForPackageOwnedByOrg](Get-GitHubPackageAllPackageVersionsForPackageOwnedByOrg.md) | Get-GHPackageAllPackageVersionsForPackageOwnedByOrg | GET | `/orgs/{org}/packages/{package_type}/{package_name}/versions` | List package versions for a package owned by an organization |
| [Get-GitHubPackageAllPackageVersionsForPackageOwnedByUser](Get-GitHubPackageAllPackageVersionsForPackageOwnedByUser.md) | Get-GHPackageAllPackageVersionsForPackageOwnedByUser | GET | `/users/{username}/packages/{package_type}/{package_name}/versions` | List package versions for a package owned by a user |
| [Get-GitHubPackageDockerMigrationConflictingPackagesForAuthenticatedUser](Get-GitHubPackageDockerMigrationConflictingPackagesForAuthenticatedUser.md) | Get-GHPackageDockerMigrationConflictingPackagesForAuthenticatedUser | GET | `/user/docker/conflicts` | Get list of conflicting packages during Docker migration for authenticated-user |
| [Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization](Get-GitHubPackageDockerMigrationConflictingPackagesForOrganization.md) | Get-GHPackageDockerMigrationConflictingPackagesForOrganization | GET | `/orgs/{org}/docker/conflicts` | Get list of conflicting packages during Docker migration for organization |
| [Get-GitHubPackageDockerMigrationConflictingPackagesForUser](Get-GitHubPackageDockerMigrationConflictingPackagesForUser.md) | Get-GHPackageDockerMigrationConflictingPackagesForUser | GET | `/users/{username}/docker/conflicts` | Get list of conflicting packages during Docker migration for user |
| [Get-GitHubPackageForAuthenticatedUser](Get-GitHubPackageForAuthenticatedUser.md) | Get-GHPackageForAuthenticatedUser | GET | `/user/packages/{package_type}/{package_name}` | Get a package for the authenticated user |
| [Get-GitHubPackageForAuthenticatedUserList](Get-GitHubPackageForAuthenticatedUserList.md) | Get-GHPackageForAuthenticatedUserList | GET | `/user/packages` | List packages for the authenticated user's namespace |
| [Get-GitHubPackageForOrganization](Get-GitHubPackageForOrganization.md) | Get-GHPackageForOrganization | GET | `/orgs/{org}/packages/{package_type}/{package_name}` | Get a package for an organization |
| [Get-GitHubPackageForOrganizationList](Get-GitHubPackageForOrganizationList.md) | Get-GHPackageForOrganizationList | GET | `/orgs/{org}/packages` | List packages for an organization |
| [Get-GitHubPackageForUser](Get-GitHubPackageForUser.md) | Get-GHPackageForUser | GET | `/users/{username}/packages/{package_type}/{package_name}` | Get a package for a user |
| [Get-GitHubPackageForUserList](Get-GitHubPackageForUserList.md) | Get-GHPackageForUserList | GET | `/users/{username}/packages` | List packages for a user |
| [Get-GitHubPackageVersionForAuthenticatedUser](Get-GitHubPackageVersionForAuthenticatedUser.md) | Get-GHPackageVersionForAuthenticatedUser | GET | `/user/packages/{package_type}/{package_name}/versions/{package_version_id}` | Get a package version for the authenticated user |
| [Get-GitHubPackageVersionForOrganization](Get-GitHubPackageVersionForOrganization.md) | Get-GHPackageVersionForOrganization | GET | `/orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}` | Get a package version for an organization |
| [Get-GitHubPackageVersionForUser](Get-GitHubPackageVersionForUser.md) | Get-GHPackageVersionForUser | GET | `/users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}` | Get a package version for a user |
| [New-GitHubPackageRestorePackageForAuthenticatedUser](New-GitHubPackageRestorePackageForAuthenticatedUser.md) | Get-GHNewPackageRestorePackageForAuthenticatedUser | POST | `/user/packages/{package_type}/{package_name}/restore` | Restore a package for the authenticated user |
| [New-GitHubPackageRestorePackageForOrg](New-GitHubPackageRestorePackageForOrg.md) | Get-GHNewPackageRestorePackageForOrg | POST | `/orgs/{org}/packages/{package_type}/{package_name}/restore` | Restore a package for an organization |
| [New-GitHubPackageRestorePackageForUser](New-GitHubPackageRestorePackageForUser.md) | Get-GHNewPackageRestorePackageForUser | POST | `/users/{username}/packages/{package_type}/{package_name}/restore` | Restore a package for a user |
| [New-GitHubPackageRestorePackageVersionForAuthenticatedUser](New-GitHubPackageRestorePackageVersionForAuthenticatedUser.md) | Get-GHNewPackageRestorePackageVersionForAuthenticatedUser | POST | `/user/packages/{package_type}/{package_name}/versions/{package_version_id}/restore` | Restore a package version for the authenticated user |
| [New-GitHubPackageRestorePackageVersionForOrg](New-GitHubPackageRestorePackageVersionForOrg.md) | Get-GHNewPackageRestorePackageVersionForOrg | POST | `/orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore` | Restore package version for an organization |
| [New-GitHubPackageRestorePackageVersionForUser](New-GitHubPackageRestorePackageVersionForUser.md) | Get-GHNewPackageRestorePackageVersionForUser | POST | `/users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}/restore` | Restore package version for a user |
| [Remove-GitHubPackageForAuthenticatedUser](Remove-GitHubPackageForAuthenticatedUser.md) | Get-GHRemovePackageForAuthenticatedUser | DELETE | `/user/packages/{package_type}/{package_name}` | Delete a package for the authenticated user |
| [Remove-GitHubPackageForOrg](Remove-GitHubPackageForOrg.md) | Get-GHRemovePackageForOrg | DELETE | `/orgs/{org}/packages/{package_type}/{package_name}` | Delete a package for an organization |
| [Remove-GitHubPackageForUser](Remove-GitHubPackageForUser.md) | Get-GHRemovePackageForUser | DELETE | `/users/{username}/packages/{package_type}/{package_name}` | Delete a package for a user |
| [Remove-GitHubPackageVersionForAuthenticatedUser](Remove-GitHubPackageVersionForAuthenticatedUser.md) | Get-GHRemovePackageVersionForAuthenticatedUser | DELETE | `/user/packages/{package_type}/{package_name}/versions/{package_version_id}` | Delete a package version for the authenticated user |
| [Remove-GitHubPackageVersionForOrg](Remove-GitHubPackageVersionForOrg.md) | Get-GHRemovePackageVersionForOrg | DELETE | `/orgs/{org}/packages/{package_type}/{package_name}/versions/{package_version_id}` | Delete package version for an organization |
| [Remove-GitHubPackageVersionForUser](Remove-GitHubPackageVersionForUser.md) | Get-GHRemovePackageVersionForUser | DELETE | `/users/{username}/packages/{package_type}/{package_name}/versions/{package_version_id}` | Delete package version for a user |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
