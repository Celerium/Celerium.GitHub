---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestCreationCapForRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Interactions
PlatyPS schema version: 2024-05-01
title: Get-GitHubInteractionPullRequestCreationCapForRepo
---
{% raw %}

# Get-GitHubInteractionPullRequestCreationCapForRepo

## SYNOPSIS

Get pull request creation cap for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubInteractionPullRequestCreationCapForRepo [-Owner] <string> [-Repo] <string>
 [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHInteractionPullRequestCreationCapForRepo

## DESCRIPTION

The Get-GitHubInteractionPullRequestCreationCapForRepo cmdlet invokes the GET method of the /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap endpoint (Get pull request creation cap for a repository)

Gets the pull request creation cap configuration for a repository.
The cap limits the number of open pull requests a user can have at one time.

Only users with admin access to the repository can view the cap configuration.

Endpoint: GET /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubInteractionPullRequestCreationCapForRepo -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/interaction-limits/pulls/creation-cap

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

OperationId: interactions/get-pull-request-creation-cap-for-repo
Category: interactions / repos


## RELATED LINKS

- [](https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-pull-request-creation-cap-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestCreationCapForRepo.html)
- [https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#get-pull-request-creation-cap-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Interactions/Get-GitHubInteractionPullRequestCreationCapForRepo.html]()
{% endraw %}
