---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestBypassListForRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Interactions
PlatyPS schema version: 2024-05-01
title: Get-GitHubInteractionPullRequestBypassListForRepo
---
{% raw %}

# Get-GitHubInteractionPullRequestBypassListForRepo

## SYNOPSIS

Get pull request creation cap bypass list for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubInteractionPullRequestBypassListForRepo [-Owner] <string> [-Repo] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHInteractionPullRequestBypassListForRepo

## DESCRIPTION

The Get-GitHubInteractionPullRequestBypassListForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list endpoint (Get pull request creation cap bypass list for a repository)

Lists the users that are on the pull request creation cap bypass list for a
repository.
Users on this list can create pull requests regardless of any
configured pull request creation cap.

Only users with maintainer permissions can view the bypass list.

Endpoint: GET /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubInteractionPullRequestBypassListForRepo -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list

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

OperationId: interactions/get-pull-request-bypass-list-for-repo
Category: interactions / repos


## RELATED LINKS

- [](https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-pull-request-creation-cap-bypass-list-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestBypassListForRepo.html)
- [https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-pull-request-creation-cap-bypass-list-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestBypassListForRepo.html]()
{% endraw %}
