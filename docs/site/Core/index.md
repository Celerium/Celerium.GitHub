---
title: Core
parent: Commands
has_children: true
nav_order: 21
---

# Core

{: .highlight }
14 commands. Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Add-GitHubApiKey](Add-GitHubApiKey.md) | Get-GHAddApiKey |  |  | Sets the GitHub token used to authenticate API calls |
| [Add-GitHubBaseUri](Add-GitHubBaseUri.md) | Get-GHAddBaseUri |  |  | Sets the base uri of the GitHub API |
| [Export-GitHubModuleSettings](Export-GitHubModuleSettings.md) | Get-GHExportModuleSettings |  |  | Saves the module settings & token to a file |
| [Get-GitHubApiKey](Get-GitHubApiKey.md) | Get-GHApiKey |  |  | Gets the stored GitHub token |
| [Get-GitHubBaseUri](Get-GitHubBaseUri.md) | Get-GHBaseUri |  |  | Gets the base uri of the GitHub API |
| [Get-GitHubLastResponse](Get-GitHubLastResponse.md) | Get-GHLastResponse |  |  | Gets the metadata of the last GitHub API response |
| [Get-GitHubModuleSettings](Get-GitHubModuleSettings.md) | Get-GHModuleSettings |  |  | Gets the current module settings |
| [Import-GitHubModuleSettings](Import-GitHubModuleSettings.md) | Get-GHImportModuleSettings |  |  | Imports saved module settings & token |
| [Initialize-GitHubModuleSettings](Initialize-GitHubModuleSettings.md) | Get-GHInitializeModuleSettings |  |  | Changes the in-memory settings of the module |
| [Invoke-GitHubRequest](Invoke-GitHubRequest.md) | Get-GHInvokeRequest |  |  | Sends a request to the GitHub REST API |
| [Remove-GitHubApiKey](Remove-GitHubApiKey.md) | Get-GHRemoveApiKey |  |  | Removes the stored GitHub token |
| [Remove-GitHubBaseUri](Remove-GitHubBaseUri.md) | Get-GHRemoveBaseUri |  |  | Resets the base uri of the GitHub API to the default |
| [Remove-GitHubModuleSettings](Remove-GitHubModuleSettings.md) | Get-GHRemoveModuleSettings |  |  | Removes the saved module settings file |
| [Test-GitHubApiKey](Test-GitHubApiKey.md) | Get-GHTestApiKey |  |  | Tests the GitHub token |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
