---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsAllowedActionsRepository.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: Get-GitHubActionsAllowedActionsRepository
---
{% raw %}

# Get-GitHubActionsAllowedActionsRepository

## SYNOPSIS

Get allowed actions and reusable workflows for a repository

## SYNTAX

### __AllParameterSets

```
Get-GitHubActionsAllowedActionsRepository [-Owner] <string> [-Repo] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHActionsAllowedActionsRepository

## DESCRIPTION

The Get-GitHubActionsAllowedActionsRepository cmdlet invokes the GET method of the /repos/{owner}/{repo}/actions/permissions/selected-actions endpoint (Get allowed actions and reusable workflows for a repository)

Gets the settings for selected actions and reusable workflows that are allowed in a repository.
To use this endpoint, the repository policy for 'allowed_actions' must be configured to 'selected'.
For more information, see "Set GitHub Actions permissions for a repository (#set-github-actions-permissions-for-a-repository)."

OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: GET /repos/{owner}/{repo}/actions/permissions/selected-actions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubActionsAllowedActionsRepository -Owner 'octocat' -Repo 'Hello-World'
```

Invokes GET /repos/{owner}/{repo}/actions/permissions/selected-actions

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

OperationId: actions/get-allowed-actions-repository
Category: actions / permissions


## RELATED LINKS

- [](https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-allowed-actions-and-reusable-workflows-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsAllowedActionsRepository.html)
- [https://docs.github.com/rest/actions/permissions?apiVersion=2026-03-10#get-allowed-actions-and-reusable-workflows-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/Get-GitHubActionsAllowedActionsRepository.html]()
{% endraw %}
