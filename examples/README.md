# Celerium.GitHub examples

Small, self contained scripts that show how to use the module. Each script takes the owner, repository,
and token as parameters. **No script contains a credential.**

| Script | Shows |
|---|---|
| [01-Authentication.ps1](01-Authentication.ps1) | Importing the module, token from a `SecureString` or `GITHUB_TOKEN`, GitHub Enterprise Server, `Test-GitHubApiKey` |
| [02-GetResources.ps1](02-GetResources.ps1) | Read only commands: `Get-GitHubRepository`, `Get-GitHubRepositoryLanguages`, `Get-GitHubRepositoryReadme` |
| [03-CreateUpdateDelete.ps1](03-CreateUpdateDelete.ps1) | `New-`, `Set-`, `Remove-` commands with `-WhatIf` and `-Confirm` (creates and deletes a temporary private repository) |
| [04-RequestBodies.ps1](04-RequestBodies.ps1) | Typed parameters versus `-Body`, arrays, JSON strings (uses `-WhatIf`, changes nothing) |
| [05-Pagination.ps1](05-Pagination.ps1) | `-PerPage`, `-Page`, `-AllResults`, `Get-GitHubLastResponse`, `Get-GitHubRateLimit` |
| [06-ErrorHandling.ps1](06-ErrorHandling.ps1) | `try/catch`, `FullyQualifiedErrorId` (`GitHubApi.404`), `TargetObject.StatusCode`, yes/no endpoints |
| [07-Downloads.ps1](07-Downloads.ps1) | `-OutFile` downloads and `Invoke-GitHubRequest` |

## Running an example

```powershell
# Token from the environment (GITHUB_TOKEN or GH_TOKEN is used automatically)
$env:GITHUB_TOKEN = Read-Host -Prompt 'GitHub token'   # or set it in your profile / secret store

.\02-GetResources.ps1 -Owner octocat -Repo Hello-World

# Token as a SecureString
$Token = Read-Host -Prompt 'GitHub token' -AsSecureString
.\02-GetResources.ps1 -Owner octocat -Repo Hello-World -Token $Token
```

Public data works without a token (with a much lower rate limit). Use a fine-grained personal access token
with the least permissions you need. The scripts that change data (`03-CreateUpdateDelete.ps1`) should always
be run with `-WhatIf` first.

## Naming convention

| HTTP method | Verb | Example |
|---|---|---|
| GET | `Get` | `Get-GitHubRepository` |
| POST | `New` | `New-GitHubIssue` |
| PATCH, PUT | `Set` | `Set-GitHubRepository` |
| DELETE | `Remove` | `Remove-GitHubRepository` |

Every command has an alias, `Get-GH<Noun>` (the verb is part of the alias unless it is `Get`):
`Get-GHRepository`, `Get-GHNewIssue`, `Get-GHSetRepository`, `Get-GHRemoveRepository`.

Parameters are the PascalCase version of the names in the GitHub documentation (`per_page` is `-PerPage`).
Find a command with `Get-Command -Module Celerium.GitHub -Name '*Issue*'` or in the
[command reference](https://celerium.github.io/Celerium.GitHub/site/).

The examples are checked by `tests/Build/Examples.Tests.ps1`: every command and parameter used in them must
exist in the module.
