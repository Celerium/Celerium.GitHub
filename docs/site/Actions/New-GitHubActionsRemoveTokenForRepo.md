---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsRemoveTokenForRepo.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Actions
PlatyPS schema version: 2024-05-01
title: New-GitHubActionsRemoveTokenForRepo
---
{% raw %}

# New-GitHubActionsRemoveTokenForRepo

## SYNOPSIS

Create a remove token for a repository

## SYNTAX

### __AllParameterSets

```
New-GitHubActionsRemoveTokenForRepo [-Owner] <string> [-Repo] <string> [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewActionsRemoveTokenForRepo

## DESCRIPTION

The New-GitHubActionsRemoveTokenForRepo cmdlet invokes the POST method of the /repos/{owner}/{repo}/actions/runners/remove-token endpoint (Create a remove token for a repository)

Returns a token that you can pass to the 'config' script to remove a self-hosted runner from an repository.
The token expires after one hour.

For example, you can replace 'TOKEN' in the following example with the registration token provided by this endpoint to remove your self-hosted runner from an organization:

./config.sh remove --token TOKEN

Authenticated users must have admin access to the repository to use this endpoint.

OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: POST /repos/{owner}/{repo}/actions/runners/remove-token
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubActionsRemoveTokenForRepo -Owner 'octocat' -Repo 'Hello-World'
```

Invokes POST /repos/{owner}/{repo}/actions/runners/remove-token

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

OperationId: actions/create-remove-token-for-repo
Category: actions / self-hosted-runners


## RELATED LINKS

- [](https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-remove-token-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsRemoveTokenForRepo.html)
- [https://docs.github.com/rest/actions/self-hosted-runners?apiVersion=2026-03-10#create-a-remove-token-for-a-repository
https://celerium.github.io/Celerium.GitHub/site/Actions/New-GitHubActionsRemoveTokenForRepo.html]()
{% endraw %}
