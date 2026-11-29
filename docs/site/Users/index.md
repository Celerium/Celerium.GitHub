---
title: Users
parent: Commands
has_children: true
nav_order: 52
---

# Users

{: .highlight }
55 commands (DELETE 11, GET 29, PATCH 3, POST 9, PUT 3). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubUser](Get-GitHubUser.md) | Get-GHUser | GET | `/users` | List users |
| [Get-GitHubUserAttestations](Get-GitHubUserAttestations.md) | Get-GHUserAttestations | GET | `/users/{username}/attestations/{subject_digest}` | List attestations |
| [Get-GitHubUserAuthenticated](Get-GitHubUserAuthenticated.md) | Get-GHUserAuthenticated | GET | `/user` | Get the authenticated user |
| [Get-GitHubUserBlockedByAuthenticatedUser](Get-GitHubUserBlockedByAuthenticatedUser.md) | Get-GHUserBlockedByAuthenticatedUser | GET | `/user/blocks` | List users blocked by the authenticated user |
| [Get-GitHubUserById](Get-GitHubUserById.md) | Get-GHUserById | GET | `/user/{account_id}` | Get a user using their ID |
| [Get-GitHubUserByUsername](Get-GitHubUserByUsername.md) | Get-GHUserByUsername | GET | `/users/{username}` | Get a user |
| [Get-GitHubUserCheckBlocked](Get-GitHubUserCheckBlocked.md) | Get-GHUserCheckBlocked | GET | `/user/blocks/{username}` | Check if a user is blocked by the authenticated user |
| [Get-GitHubUserCheckFollowingForUser](Get-GitHubUserCheckFollowingForUser.md) | Get-GHUserCheckFollowingForUser | GET | `/users/{username}/following/{target_user}` | Check if a user follows another user |
| [Get-GitHubUserCheckPersonIsFollowedByAuthenticated](Get-GitHubUserCheckPersonIsFollowedByAuthenticated.md) | Get-GHUserCheckPersonIsFollowedByAuthenticated | GET | `/user/following/{username}` | Check if a person is followed by the authenticated user |
| [Get-GitHubUserContextForUser](Get-GitHubUserContextForUser.md) | Get-GHUserContextForUser | GET | `/users/{username}/hovercard` | Get contextual information for a user |
| [Get-GitHubUserEmailsForAuthenticatedUser](Get-GitHubUserEmailsForAuthenticatedUser.md) | Get-GHUserEmailsForAuthenticatedUser | GET | `/user/emails` | List email addresses for the authenticated user |
| [Get-GitHubUserFollowedByAuthenticatedUser](Get-GitHubUserFollowedByAuthenticatedUser.md) | Get-GHUserFollowedByAuthenticatedUser | GET | `/user/following` | List the people the authenticated user follows |
| [Get-GitHubUserFollowersForAuthenticatedUser](Get-GitHubUserFollowersForAuthenticatedUser.md) | Get-GHUserFollowersForAuthenticatedUser | GET | `/user/followers` | List followers of the authenticated user |
| [Get-GitHubUserFollowersForUser](Get-GitHubUserFollowersForUser.md) | Get-GHUserFollowersForUser | GET | `/users/{username}/followers` | List followers of a user |
| [Get-GitHubUserFollowingForUser](Get-GitHubUserFollowingForUser.md) | Get-GHUserFollowingForUser | GET | `/users/{username}/following` | List the people a user follows |
| [Get-GitHubUserGpgKeyForAuthenticatedUser](Get-GitHubUserGpgKeyForAuthenticatedUser.md) | Get-GHUserGpgKeyForAuthenticatedUser | GET | `/user/gpg_keys/{gpg_key_id}` | Get a GPG key for the authenticated user |
| [Get-GitHubUserGpgKeysForAuthenticatedUser](Get-GitHubUserGpgKeysForAuthenticatedUser.md) | Get-GHUserGpgKeysForAuthenticatedUser | GET | `/user/gpg_keys` | List GPG keys for the authenticated user |
| [Get-GitHubUserGpgKeysForUser](Get-GitHubUserGpgKeysForUser.md) | Get-GHUserGpgKeysForUser | GET | `/users/{username}/gpg_keys` | List GPG keys for a user |
| [Get-GitHubUserIssueFieldsForAuthenticatedUser](Get-GitHubUserIssueFieldsForAuthenticatedUser.md) | Get-GHUserIssueFieldsForAuthenticatedUser | GET | `/user/issue-fields` | List issue fields |
| [Get-GitHubUserIssueTypesForAuthenticatedUser](Get-GitHubUserIssueTypesForAuthenticatedUser.md) | Get-GHUserIssueTypesForAuthenticatedUser | GET | `/user/issue-types` | List issue types |
| [Get-GitHubUserPublicEmailsForAuthenticatedUser](Get-GitHubUserPublicEmailsForAuthenticatedUser.md) | Get-GHUserPublicEmailsForAuthenticatedUser | GET | `/user/public_emails` | List public email addresses for the authenticated user |
| [Get-GitHubUserPublicKeysForUser](Get-GitHubUserPublicKeysForUser.md) | Get-GHUserPublicKeysForUser | GET | `/users/{username}/keys` | List public keys for a user |
| [Get-GitHubUserPublicSshKeyForAuthenticatedUser](Get-GitHubUserPublicSshKeyForAuthenticatedUser.md) | Get-GHUserPublicSshKeyForAuthenticatedUser | GET | `/user/keys/{key_id}` | Get a public SSH key for the authenticated user |
| [Get-GitHubUserPublicSshKeysForAuthenticatedUser](Get-GitHubUserPublicSshKeysForAuthenticatedUser.md) | Get-GHUserPublicSshKeysForAuthenticatedUser | GET | `/user/keys` | List public SSH keys for the authenticated user |
| [Get-GitHubUserSocialAccountsForAuthenticatedUser](Get-GitHubUserSocialAccountsForAuthenticatedUser.md) | Get-GHUserSocialAccountsForAuthenticatedUser | GET | `/user/social_accounts` | List social accounts for the authenticated user |
| [Get-GitHubUserSocialAccountsForUser](Get-GitHubUserSocialAccountsForUser.md) | Get-GHUserSocialAccountsForUser | GET | `/users/{username}/social_accounts` | List social accounts for a user |
| [Get-GitHubUserSshSigningKeyForAuthenticatedUser](Get-GitHubUserSshSigningKeyForAuthenticatedUser.md) | Get-GHUserSshSigningKeyForAuthenticatedUser | GET | `/user/ssh_signing_keys/{ssh_signing_key_id}` | Get an SSH signing key for the authenticated user |
| [Get-GitHubUserSshSigningKeysForAuthenticatedUser](Get-GitHubUserSshSigningKeysForAuthenticatedUser.md) | Get-GHUserSshSigningKeysForAuthenticatedUser | GET | `/user/ssh_signing_keys` | List SSH signing keys for the authenticated user |
| [Get-GitHubUserSshSigningKeysForUser](Get-GitHubUserSshSigningKeysForUser.md) | Get-GHUserSshSigningKeysForUser | GET | `/users/{username}/ssh_signing_keys` | List SSH signing keys for a user |
| [New-GitHubUserAddEmailForAuthenticatedUser](New-GitHubUserAddEmailForAuthenticatedUser.md) | Get-GHNewUserAddEmailForAuthenticatedUser | POST | `/user/emails` | Add an email address for the authenticated user |
| [New-GitHubUserAddSocialAccountForAuthenticatedUser](New-GitHubUserAddSocialAccountForAuthenticatedUser.md) | Get-GHNewUserAddSocialAccountForAuthenticatedUser | POST | `/user/social_accounts` | Add social accounts for the authenticated user |
| [New-GitHubUserDeleteAttestationsBulk](New-GitHubUserDeleteAttestationsBulk.md) | Get-GHNewUserDeleteAttestationsBulk | POST | `/users/{username}/attestations/delete-request` | Delete attestations in bulk |
| [New-GitHubUserGpgKeyForAuthenticatedUser](New-GitHubUserGpgKeyForAuthenticatedUser.md) | Get-GHNewUserGpgKeyForAuthenticatedUser | POST | `/user/gpg_keys` | Create a GPG key for the authenticated user |
| [New-GitHubUserIssueFieldForAuthenticatedUser](New-GitHubUserIssueFieldForAuthenticatedUser.md) | Get-GHNewUserIssueFieldForAuthenticatedUser | POST | `/user/issue-fields` | Create an issue field |
| [New-GitHubUserIssueTypeForAuthenticatedUser](New-GitHubUserIssueTypeForAuthenticatedUser.md) | Get-GHNewUserIssueTypeForAuthenticatedUser | POST | `/user/issue-types` | Create an issue type |
| [New-GitHubUserListAttestationsBulk](New-GitHubUserListAttestationsBulk.md) | Get-GHNewUserListAttestationsBulk | POST | `/users/{username}/attestations/bulk-list` | List attestations by bulk subject digests |
| [New-GitHubUserPublicSshKeyForAuthenticatedUser](New-GitHubUserPublicSshKeyForAuthenticatedUser.md) | Get-GHNewUserPublicSshKeyForAuthenticatedUser | POST | `/user/keys` | Create a public SSH key for the authenticated user |
| [New-GitHubUserSshSigningKeyForAuthenticatedUser](New-GitHubUserSshSigningKeyForAuthenticatedUser.md) | Get-GHNewUserSshSigningKeyForAuthenticatedUser | POST | `/user/ssh_signing_keys` | Create a SSH signing key for the authenticated user |
| [Remove-GitHubUserAttestationsById](Remove-GitHubUserAttestationsById.md) | Get-GHRemoveUserAttestationsById | DELETE | `/users/{username}/attestations/{attestation_id}` | Delete attestations by ID |
| [Remove-GitHubUserAttestationsBySubjectDigest](Remove-GitHubUserAttestationsBySubjectDigest.md) | Get-GHRemoveUserAttestationsBySubjectDigest | DELETE | `/users/{username}/attestations/digest/{subject_digest}` | Delete attestations by subject digest |
| [Remove-GitHubUserEmailForAuthenticatedUser](Remove-GitHubUserEmailForAuthenticatedUser.md) | Get-GHRemoveUserEmailForAuthenticatedUser | DELETE | `/user/emails` | Delete an email address for the authenticated user |
| [Remove-GitHubUserGpgKeyForAuthenticatedUser](Remove-GitHubUserGpgKeyForAuthenticatedUser.md) | Get-GHRemoveUserGpgKeyForAuthenticatedUser | DELETE | `/user/gpg_keys/{gpg_key_id}` | Delete a GPG key for the authenticated user |
| [Remove-GitHubUserIssueFieldForAuthenticatedUser](Remove-GitHubUserIssueFieldForAuthenticatedUser.md) | Get-GHRemoveUserIssueFieldForAuthenticatedUser | DELETE | `/user/issue-fields/{issue_field_id}` | Delete an issue field |
| [Remove-GitHubUserIssueTypeForAuthenticatedUser](Remove-GitHubUserIssueTypeForAuthenticatedUser.md) | Get-GHRemoveUserIssueTypeForAuthenticatedUser | DELETE | `/user/issue-types/{issue_type_id}` | Delete an issue type |
| [Remove-GitHubUserPublicSshKeyForAuthenticatedUser](Remove-GitHubUserPublicSshKeyForAuthenticatedUser.md) | Get-GHRemoveUserPublicSshKeyForAuthenticatedUser | DELETE | `/user/keys/{key_id}` | Delete a public SSH key for the authenticated user |
| [Remove-GitHubUserSocialAccountForAuthenticatedUser](Remove-GitHubUserSocialAccountForAuthenticatedUser.md) | Get-GHRemoveUserSocialAccountForAuthenticatedUser | DELETE | `/user/social_accounts` | Delete social accounts for the authenticated user |
| [Remove-GitHubUserSshSigningKeyForAuthenticatedUser](Remove-GitHubUserSshSigningKeyForAuthenticatedUser.md) | Get-GHRemoveUserSshSigningKeyForAuthenticatedUser | DELETE | `/user/ssh_signing_keys/{ssh_signing_key_id}` | Delete an SSH signing key for the authenticated user |
| [Remove-GitHubUserUnblock](Remove-GitHubUserUnblock.md) | Get-GHRemoveUserUnblock | DELETE | `/user/blocks/{username}` | Unblock a user |
| [Remove-GitHubUserUnfollow](Remove-GitHubUserUnfollow.md) | Get-GHRemoveUserUnfollow | DELETE | `/user/following/{username}` | Unfollow a user |
| [Set-GitHubUserAuthenticated](Set-GitHubUserAuthenticated.md) | Get-GHSetUserAuthenticated | PATCH | `/user` | Update the authenticated user |
| [Set-GitHubUserBlock](Set-GitHubUserBlock.md) | Get-GHSetUserBlock | PUT | `/user/blocks/{username}` | Block a user |
| [Set-GitHubUserFollow](Set-GitHubUserFollow.md) | Get-GHSetUserFollow | PUT | `/user/following/{username}` | Follow a user |
| [Set-GitHubUserIssueFieldForAuthenticatedUser](Set-GitHubUserIssueFieldForAuthenticatedUser.md) | Get-GHSetUserIssueFieldForAuthenticatedUser | PATCH | `/user/issue-fields/{issue_field_id}` | Update an issue field |
| [Set-GitHubUserIssueTypeForAuthenticatedUser](Set-GitHubUserIssueTypeForAuthenticatedUser.md) | Get-GHSetUserIssueTypeForAuthenticatedUser | PUT | `/user/issue-types/{issue_type_id}` | Update an issue type |
| [Set-GitHubUserPrimaryEmailVisibilityForAuthenticatedUser](Set-GitHubUserPrimaryEmailVisibilityForAuthenticatedUser.md) | Get-GHSetUserPrimaryEmailVisibilityForAuthenticatedUser | PATCH | `/user/email/visibility` | Set primary email visibility for the authenticated user |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
