---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryRunnerSettings.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Dependabot
PlatyPS schema version: 2024-05-01
title: Get-GitHubDependabotRepositoryRunnerSettings
---
{% raw %}

# Get-GitHubDependabotRepositoryRunnerSettings

## SYNOPSIS

Get repository Dependabot runner settings

## SYNTAX

### __AllParameterSets

```
Get-GitHubDependabotRepositoryRunnerSettings [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHDependabotRepositoryRunnerSettings

## DESCRIPTION

The Get-GitHubDependabotRepositoryRunnerSettings cmdlet invokes the GET method of the /repos/{owner}/{repo}/dependabot/runner-settings endpoint (Get repository Dependabot runner settings)

Gets the runner Dependabot uses for this repository: standard GitHub-hosted
runners, or labeled runners with their labels and optional runner group.
The
response matches the repository's code security settings page.

Labeled runners take effect only for private and internal repositories with
GitHub Actions enabled.
Otherwise, the response shows 'standard'.

Repository administrators and users who can manage security products for the
repository can use this endpoint.
OAuth app tokens and personal access tokens
(classic) require the 'repo' scope for both public and private repositories.
GitHub App tokens and fine-grained personal access tokens require repository
Administration read permission.
Workflow 'GITHUB_TOKEN' access is not supported.

Endpoint: GET /repos/{owner}/{repo}/dependabot/runner-settings
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubDependabotRepositoryRunnerSettings -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/dependabot/runner-settings

## PARAMETERS

### -Accept

The Accept header (media type) of the request
Default value: application/vnd.github+json

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Owner

The account owner of the repository.
The name is not case sensitive.

Path parameter [ owner ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Repo

The name of the repository without the '.git' extension.
The name is not case sensitive.

Path parameter [ repo ]

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### Objects with properties named like the path parameters can be piped to this function

{{ Fill in the Description }}

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: dependabot/get-repository-runner-settings
Category: dependabot / runner-settings


## RELATED LINKS

- [](https://docs.github.com/rest/dependabot/runner-settings?apiVersion=2026-03-10#get-repository-dependabot-runner-settings
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryRunnerSettings.html)
- [https://docs.github.com/rest/dependabot/runner-settings?apiVersion=2026-03-10#get-repository-dependabot-runner-settings
https://celerium.github.io/Celerium.GitHub/site/Dependabot/Get-GitHubDependabotRepositoryRunnerSettings.html]()
{% endraw %}
