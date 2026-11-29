---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCacheRetentionLimitForRepository.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsCacheRetentionLimitForRepository
---
{% raw %}

# Get-GitHubActionsCacheRetentionLimitForRepository

## SYNOPSIS

Get GitHub Actions cache retention limit for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsCacheRetentionLimitForRepository [-Owner] <string> [-Repo] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsCacheRetentionLimitForRepository

## DESCRIPTION

The Get-GitHubActionsCacheRetentionLimitForRepository cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/cache/retention-limit endpoint (Get GitHub Actions cache retention limit for a repository)

Gets GitHub Actions cache retention limit for a repository.
This determines how long caches will be retained for, if
not manually removed or evicted due to size constraints.

OAuth tokens and personal access tokens (classic) need the 'admin:repository' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/actions/cache/retention-limit
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsCacheRetentionLimitForRepository -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/actions/cache/retention-limit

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

OperationId: actions/get-actions-cache-retention-limit-for-repository
Category: actions / cache


## RELATED LINKS

- [](https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCacheRetentionLimitForRepository.html)
- [https://docs.github.com/rest/actions/cache?apiVersion=2026-03-10#get-github-actions-cache-retention-limit-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsCacheRetentionLimitForRepository.html]()
{% endraw %}
