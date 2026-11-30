---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryPunchCardStats.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Metrics
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryPunchCardStats
---
{% raw %}

# Get-GitHubRepositoryPunchCardStats

## SYNOPSIS

Get the hourly commit count for each day

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryPunchCardStats [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryPunchCardStats

## DESCRIPTION

The Get-GitHubRepositoryPunchCardStats cmdlet invokes the GET method of the /repos/{owner}/{repo}/stats/punch_card endpoint (Get the hourly commit count for each day)

Each array contains the day number, hour number, and number of commits:

- '0-6': Sunday - Saturday
- '0-23': Hour of day
- Number of commits

For example, '[2, 14, 25]' indicates that there were 25 total commits, during the 2:00pm hour on Tuesdays.
All times are based on the time zone of individual commits.

Endpoint: GET /repos/{owner}/{repo}/stats/punch_card
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryPunchCardStats -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/stats/punch_card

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

OperationId: repos/get-punch-card-stats
Category: metrics / statistics


## RELATED LINKS

- [](https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-hourly-commit-count-for-each-day
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryPunchCardStats.html)
- [https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-hourly-commit-count-for-each-day
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryPunchCardStats.html]()
{% endraw %}
