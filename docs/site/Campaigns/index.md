---
title: Campaigns
parent: Commands
has_children: true
nav_order: 9
---

# Campaigns

{: .highlight }
5 commands (DELETE 1, GET 2, PATCH 1, POST 1). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubCampaignOrgCampaigns](Get-GitHubCampaignOrgCampaigns.md) | Get-GHCampaignOrgCampaigns | GET | `/orgs/{org}/campaigns` | List campaigns for an organization |
| [Get-GitHubCampaignSummary](Get-GitHubCampaignSummary.md) | Get-GHCampaignSummary | GET | `/orgs/{org}/campaigns/{campaign_number}` | Get a campaign for an organization |
| [New-GitHubCampaign](New-GitHubCampaign.md) | Get-GHNewCampaign | POST | `/orgs/{org}/campaigns` | Create a campaign for an organization |
| [Remove-GitHubCampaign](Remove-GitHubCampaign.md) | Get-GHRemoveCampaign | DELETE | `/orgs/{org}/campaigns/{campaign_number}` | Delete a campaign for an organization |
| [Set-GitHubCampaign](Set-GitHubCampaign.md) | Get-GHSetCampaign | PATCH | `/orgs/{org}/campaigns/{campaign_number}` | Update a campaign |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
