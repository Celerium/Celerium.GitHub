---
title: Apps
parent: Commands
has_children: true
nav_order: 6
---

# Apps

{: .highlight }
37 commands (DELETE 6, GET 22, PATCH 2, POST 5, PUT 2). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubAppAccountsForPlan](Get-GitHubAppAccountsForPlan.md) | Get-GHAppAccountsForPlan | GET | `/marketplace_listing/plans/{plan_id}/accounts` | List accounts for a plan |
| [Get-GitHubAppAccountsForPlanStubbed](Get-GitHubAppAccountsForPlanStubbed.md) | Get-GHAppAccountsForPlanStubbed | GET | `/marketplace_listing/stubbed/plans/{plan_id}/accounts` | List accounts for a plan (stubbed) |
| [Get-GitHubAppAuthenticated](Get-GitHubAppAuthenticated.md) | Get-GHAppAuthenticated | GET | `/app` | Get the authenticated app |
| [Get-GitHubAppBySlug](Get-GitHubAppBySlug.md) | Get-GHAppBySlug | GET | `/apps/{app_slug}` | Get an app |
| [Get-GitHubAppInstallation](Get-GitHubAppInstallation.md) | Get-GHAppInstallation | GET | `/app/installations/{installation_id}` | Get an installation for the authenticated app |
| [Get-GitHubAppInstallationReposForAuthenticatedUser](Get-GitHubAppInstallationReposForAuthenticatedUser.md) | Get-GHAppInstallationReposForAuthenticatedUser | GET | `/user/installations/{installation_id}/repositories` | List repositories accessible to the user access token |
| [Get-GitHubAppInstallationRequestsForAuthenticatedApp](Get-GitHubAppInstallationRequestsForAuthenticatedApp.md) | Get-GHAppInstallationRequestsForAuthenticatedApp | GET | `/app/installation-requests` | List installation requests for the authenticated app |
| [Get-GitHubAppInstallations](Get-GitHubAppInstallations.md) | Get-GHAppInstallations | GET | `/app/installations` | List installations for the authenticated app |
| [Get-GitHubAppInstallationsForAuthenticatedUser](Get-GitHubAppInstallationsForAuthenticatedUser.md) | Get-GHAppInstallationsForAuthenticatedUser | GET | `/user/installations` | List app installations accessible to the user access token |
| [Get-GitHubAppOrgInstallation](Get-GitHubAppOrgInstallation.md) | Get-GHAppOrgInstallation | GET | `/orgs/{org}/installation` | Get an organization installation for the authenticated app |
| [Get-GitHubAppPlans](Get-GitHubAppPlans.md) | Get-GHAppPlans | GET | `/marketplace_listing/plans` | List plans |
| [Get-GitHubAppPlansStubbed](Get-GitHubAppPlansStubbed.md) | Get-GHAppPlansStubbed | GET | `/marketplace_listing/stubbed/plans` | List plans (stubbed) |
| [Get-GitHubAppRepoInstallation](Get-GitHubAppRepoInstallation.md) | Get-GHAppRepoInstallation | GET | `/repos/{owner}/{repo}/installation` | Get a repository installation for the authenticated app |
| [Get-GitHubAppReposAccessibleToInstallation](Get-GitHubAppReposAccessibleToInstallation.md) | Get-GHAppReposAccessibleToInstallation | GET | `/installation/repositories` | List repositories accessible to the app installation |
| [Get-GitHubAppSubscriptionPlanForAccount](Get-GitHubAppSubscriptionPlanForAccount.md) | Get-GHAppSubscriptionPlanForAccount | GET | `/marketplace_listing/accounts/{account_id}` | Get a subscription plan for an account |
| [Get-GitHubAppSubscriptionPlanForAccountStubbed](Get-GitHubAppSubscriptionPlanForAccountStubbed.md) | Get-GHAppSubscriptionPlanForAccountStubbed | GET | `/marketplace_listing/stubbed/accounts/{account_id}` | Get a subscription plan for an account (stubbed) |
| [Get-GitHubAppSubscriptionsForAuthenticatedUser](Get-GitHubAppSubscriptionsForAuthenticatedUser.md) | Get-GHAppSubscriptionsForAuthenticatedUser | GET | `/user/marketplace_purchases` | List subscriptions for the authenticated user |
| [Get-GitHubAppSubscriptionsForAuthenticatedUserStubbed](Get-GitHubAppSubscriptionsForAuthenticatedUserStubbed.md) | Get-GHAppSubscriptionsForAuthenticatedUserStubbed | GET | `/user/marketplace_purchases/stubbed` | List subscriptions for the authenticated user (stubbed) |
| [Get-GitHubAppUserInstallation](Get-GitHubAppUserInstallation.md) | Get-GHAppUserInstallation | GET | `/users/{username}/installation` | Get a user installation for the authenticated app |
| [Get-GitHubAppWebhookConfigForApp](Get-GitHubAppWebhookConfigForApp.md) | Get-GHAppWebhookConfigForApp | GET | `/app/hook/config` | Get a webhook configuration for an app |
| [Get-GitHubAppWebhookDeliveries](Get-GitHubAppWebhookDeliveries.md) | Get-GHAppWebhookDeliveries | GET | `/app/hook/deliveries` | List deliveries for an app webhook |
| [Get-GitHubAppWebhookDelivery](Get-GitHubAppWebhookDelivery.md) | Get-GHAppWebhookDelivery | GET | `/app/hook/deliveries/{delivery_id}` | Get a delivery for an app webhook |
| [New-GitHubAppCheckToken](New-GitHubAppCheckToken.md) | Get-GHNewAppCheckToken | POST | `/applications/{client_id}/token` | Check a token |
| [New-GitHubAppFromManifest](New-GitHubAppFromManifest.md) | Get-GHNewAppFromManifest | POST | `/app-manifests/{code}/conversions` | Create a GitHub App from a manifest |
| [New-GitHubAppInstallationAccessToken](New-GitHubAppInstallationAccessToken.md) | Get-GHNewAppInstallationAccessToken | POST | `/app/installations/{installation_id}/access_tokens` | Create an installation access token for an app |
| [New-GitHubAppRedeliverWebhookDelivery](New-GitHubAppRedeliverWebhookDelivery.md) | Get-GHNewAppRedeliverWebhookDelivery | POST | `/app/hook/deliveries/{delivery_id}/attempts` | Redeliver a delivery for an app webhook |
| [New-GitHubAppScopeToken](New-GitHubAppScopeToken.md) | Get-GHNewAppScopeToken | POST | `/applications/{client_id}/token/scoped` | Create a scoped access token |
| [Remove-GitHubAppAuthorization](Remove-GitHubAppAuthorization.md) | Get-GHRemoveAppAuthorization | DELETE | `/applications/{client_id}/grant` | Delete an app authorization |
| [Remove-GitHubAppInstallation](Remove-GitHubAppInstallation.md) | Get-GHRemoveAppInstallation | DELETE | `/app/installations/{installation_id}` | Delete an installation for the authenticated app |
| [Remove-GitHubAppRepoFromInstallationForAuthenticatedUser](Remove-GitHubAppRepoFromInstallationForAuthenticatedUser.md) | Get-GHRemoveAppRepoFromInstallationForAuthenticatedUser | DELETE | `/user/installations/{installation_id}/repositories/{repository_id}` | Remove a repository from an app installation |
| [Remove-GitHubAppRevokeInstallationAccessToken](Remove-GitHubAppRevokeInstallationAccessToken.md) | Get-GHRemoveAppRevokeInstallationAccessToken | DELETE | `/installation/token` | Revoke an installation access token |
| [Remove-GitHubAppToken](Remove-GitHubAppToken.md) | Get-GHRemoveAppToken | DELETE | `/applications/{client_id}/token` | Delete an app token |
| [Remove-GitHubAppUnsuspendInstallation](Remove-GitHubAppUnsuspendInstallation.md) | Get-GHRemoveAppUnsuspendInstallation | DELETE | `/app/installations/{installation_id}/suspended` | Unsuspend an app installation |
| [Set-GitHubAppAddRepoToInstallationForAuthenticatedUser](Set-GitHubAppAddRepoToInstallationForAuthenticatedUser.md) | Get-GHSetAppAddRepoToInstallationForAuthenticatedUser | PUT | `/user/installations/{installation_id}/repositories/{repository_id}` | Add a repository to an app installation |
| [Set-GitHubAppResetToken](Set-GitHubAppResetToken.md) | Get-GHSetAppResetToken | PATCH | `/applications/{client_id}/token` | Reset a token |
| [Set-GitHubAppSuspendInstallation](Set-GitHubAppSuspendInstallation.md) | Get-GHSetAppSuspendInstallation | PUT | `/app/installations/{installation_id}/suspended` | Suspend an app installation |
| [Set-GitHubAppWebhookConfigForApp](Set-GitHubAppWebhookConfigForApp.md) | Get-GHSetAppWebhookConfigForApp | PATCH | `/app/hook/config` | Update a webhook configuration for an app |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
