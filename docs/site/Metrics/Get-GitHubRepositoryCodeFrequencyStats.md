---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCodeFrequencyStats.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Metrics
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryCodeFrequencyStats
---
{% raw %}

# Get-GitHubRepositoryCodeFrequencyStats

## SYNOPSIS

Get the weekly commit activity

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryCodeFrequencyStats [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryCodeFrequencyStats

## DESCRIPTION

The Get-GitHubRepositoryCodeFrequencyStats cmdlet invokes the GET method of the /repos/{owner}/{repo}/stats/code_frequency endpoint (Get the weekly commit activity)

Returns a weekly aggregate of the number of additions and deletions pushed to a repository.
[!NOTE]
This endpoint can only be used for repositories with fewer than 10,000 commits.
If the repository contains 10,000 or more commits, a 422 status code will be returned.

Endpoint: GET /repos/{owner}/{repo}/stats/code_frequency
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryCodeFrequencyStats -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/stats/code_frequency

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

OperationId: repos/get-code-frequency-stats
Category: metrics / statistics


## RELATED LINKS

- [](https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-activity
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCodeFrequencyStats.html)
- [https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-activity
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCodeFrequencyStats.html]()
{% endraw %}
