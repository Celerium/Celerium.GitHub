---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityStargazerCountForRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Activity
PlatyPS schema version: 2024-05-01
title: Get-GitHubActivityStargazerCountForRepo
---
{% raw %}

# Get-GitHubActivityStargazerCountForRepo

## SYNOPSIS

Get stargazer count

## SYNTAX

### __AllParameterSets

```
Get-GitHubActivityStargazerCountForRepo [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActivityStargazerCountForRepo

## DESCRIPTION

The Get-GitHubActivityStargazerCountForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/stargazers/count endpoint (Get stargazer count)

Gets the current number of users who have starred the repository.
Users who previously starred the repository but later removed their star are not included.

Endpoint: GET /repos/{owner}/{repo}/stargazers/count
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActivityStargazerCountForRepo -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/stargazers/count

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

OperationId: activity/get-stargazer-count-for-repo
Category: activity / starring


## RELATED LINKS

- [](https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#get-stargazer-count
https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityStargazerCountForRepo.html)
- [https://docs.github.com/rest/activity/starring?apiVersion=2026-03-10#get-stargazer-count
https://celerium.github.io/Celerium.GitHub/site/Activity/Get-GitHubActivityStargazerCountForRepo.html]()
{% endraw %}
