---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryContributorsStats.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Metrics
PlatyPS schema version: 2024-05-01
title: Get-GitHubRepositoryContributorsStats
---
{% raw %}

# Get-GitHubRepositoryContributorsStats

## SYNOPSIS

Get all contributor commit activity

## SYNTAX

### __AllParameterSets

```
Get-GitHubRepositoryContributorsStats [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRepositoryContributorsStats

## DESCRIPTION

The Get-GitHubRepositoryContributorsStats cmdlet invokes the GET method of the /repos/{owner}/{repo}/stats/contributors endpoint (Get all contributor commit activity)

Returns the 'total' number of commits authored by the contributor.
In addition, the response includes a Weekly Hash ('weeks' array) with the following information:

- 'w' - Start of the week, given as a Unix timestamp (https://en.wikipedia.org/wiki/Unix_time).
- 'a' - Number of additions
- 'd' - Number of deletions
- 'c' - Number of commits
[!NOTE]
This endpoint will return '0' values for all addition and deletion counts in repositories with 10,000 or more commits.

Endpoint: GET /repos/{owner}/{repo}/stats/contributors
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubRepositoryContributorsStats -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/stats/contributors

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

OperationId: repos/get-contributors-stats
Category: metrics / statistics


## RELATED LINKS

- [](https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-all-contributor-commit-activity
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryContributorsStats.html)
- [https://docs.github.com/rest/metrics/statistics?apiVersion=2026-03-10#get-all-contributor-commit-activity
https://celerium.github.io/Celerium.GitHub/site/Metrics/Get-GitHubRepositoryContributorsStats.html]()
{% endraw %}
