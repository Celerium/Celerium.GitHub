---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Interactions/Remove-GitHubInteractionPullRequestBypassListForRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Interactions
PlatyPS schema version: 2024-05-01
title: Remove-GitHubInteractionPullRequestBypassListForRepo
---
{% raw %}

# Remove-GitHubInteractionPullRequestBypassListForRepo

## SYNOPSIS

Remove users from the pull request creation cap bypass list for a repository

## SYNTAX

### Default (Default)

```
Remove-GitHubInteractionPullRequestBypassListForRepo [-Owner] <string> [-Repo] <string>
 -Users <string[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Remove-GitHubInteractionPullRequestBypassListForRepo [-Owner] <string> [-Repo] <string>
 -Body <Object> [-Users <string[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveInteractionPullRequestBypassListForRepo

## DESCRIPTION

The Remove-GitHubInteractionPullRequestBypassListForRepo cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list endpoint (Remove users from the pull request creation cap bypass list for a repository)

Removes users from the pull request creation cap bypass list for a repository.
Removed users will be subject to any configured pull request creation cap.

Only users with maintainer permissions can modify the bypass list.
You can remove a maximum of 100 users per request.

Endpoint: DELETE /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubInteractionPullRequestBypassListForRepo -Owner 'octocat' -Repo 'Hello-World' -Users 'value1', 'value2' -Body @{ key = 'value' }
```

Invokes DELETE /repos/{owner}/{repo}/interaction-limits/pulls/bypass-list

### EXAMPLE 2

```powershell
Remove-GitHubInteractionPullRequestBypassListForRepo -Owner 'octocat' -Repo 'Hello-World' -Body @{ users = 'value1', 'value2' }
```

Sends the request body from a hashtable, parameters override the keys of -Body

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

### -Body

The whole request body as a hashtable or object.
Keys that are also available as parameters are overwritten by the parameter values

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Users

A list of user logins to add or remove from the bypass list.

Required unless -Body is used

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: Body
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: Default
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

OperationId: interactions/remove-pull-request-bypass-list-for-repo
Category: interactions / repos


## RELATED LINKS

- [](https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#remove-users-from-the-pull-request-creation-cap-bypass-list-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Interactions/Remove-GitHubInteractionPullRequestBypassListForRepo.html)
- [https://docs.github.com/rest/interactions/repos?apiVersion=2026-03-10#remove-users-from-the-pull-request-creation-cap-bypass-list-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Interactions/Remove-GitHubInteractionPullRequestBypassListForRepo.html]()
{% endraw %}
