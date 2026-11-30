---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryParticipationStats.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Metrics
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryParticipationStats
---
{% raw %}

# Get-GitHubRepositoryParticipationStats

## SYNOPSIS

Get the weekly commit count

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryParticipationStats [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryParticipationStats

## DESCRIPTION

The Get-GitHubRepositoryParticipationStats cmdlet invokes the GET method of the /repos/{owner}/{repo}/stats/participation endpoint (Get the weekly commit count)

Returns the total commit counts for the 'owner' and total commit counts in 'all'.
'all' is everyone combined, including the 'owner' in the last 52 weeks.
If you'd like to get the commit counts for non-owners, you can subtract 'owner' from 'all'.

The array order is oldest week (index 0) to most recent week.

The most recent week is seven days ago at UTC midnight to today at UTC midnight.

Endpoint: GET /repos/{owner}/{repo}/stats/participation
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryParticipationStats -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/stats/participation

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

OperationId: repos/get-participation-stats
Category: metrics / statistics


## RELATED LINKS

- [](https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-count
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryParticipationStats.html)
- [https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-the-weekly-commit-count
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryParticipationStats.html]()
{% endraw %}
