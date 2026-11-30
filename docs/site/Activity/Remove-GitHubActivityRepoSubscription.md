---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityRepoSubscription.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Activity
PlatyPS schema version: 2024-05-01
title: Remove-GitHubActivityRepoSubscription
---
{% raw %}

# Remove-GitHubActivityRepoSubscription

## SYNOPSIS

Delete a repository subscription

## SYNTAX

### __AllParameterSets

```
Remove-GitHubActivityRepoSubscription [-Owner] <string> [-Repo] <string> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveActivityRepoSubscription

## DESCRIPTION

The Remove-GitHubActivityRepoSubscription cmdlet invokes the DELETE method of the /repos/{owner}/{repo}/subscription endpoint (Delete a repository subscription)

This endpoint should only be used to stop watching a repository.
To control whether or not you wish to receive notifications from a repository, set the repository's subscription manually (https://docs.github.com/rest/activity/watching#set-a-repository-subscription).

Endpoint: DELETE /repos/{owner}/{repo}/subscription
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubActivityRepoSubscription -Owner 'octocat' -Repo 'Hello-World'
```

Invokes DELETE /repos/{owner}/{repo}/subscription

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

OperationId: activity/delete-repo-subscription
Category: activity / watching
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#delete-a-repository-subscription
https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityRepoSubscription.html)
- [https://docs.github.com/rest/activity/watching?apiVersion=2026-03-10#delete-a-repository-subscription
https://celerium.github.io/Celerium.GitHub/site/Activity/Remove-GitHubActivityRepoSubscription.html]()
{% endraw %}
