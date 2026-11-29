---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCommitActivityStats.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Metrics
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryCommitActivityStats
---
{% raw %}

# Get-GitHubRepositoryCommitActivityStats

## SYNOPSIS

Get the last year of commit activity

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryCommitActivityStats [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryCommitActivityStats

## DESCRIPTION

The Get-GitHubRepositoryCommitActivityStats cmdlet invokes the GET method of the /repos/{owner}/{repo}/stats/commit_activity endpoint (Get the last year of commit activity)

Returns the last year of commit activity grouped by week.
The 'days' array is a group of commits per day, starting on 'Sunday'.

Endpoint: GET /repos/{owner}/{repo}/stats/commit_activity
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryCommitActivityStats -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/stats/commit_activity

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

OperationId: repos/get-commit-activity-stats
Category: metrics / statistics


## RELATED LINKS

- [](https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-last-year-of-commit-activity
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCommitActivityStats.html)
- [https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-last-year-of-commit-activity
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryCommitActivityStats.html]()
{% endraw %}
