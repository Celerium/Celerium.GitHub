---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryReplaceAllTopics.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Repos
PlatyPS schema version: 2024-05-01
title: Set-GitHubRepositoryReplaceAllTopics
---
{% raw %}

# Set-GitHubRepositoryReplaceAllTopics

## SYNOPSIS

Replace all repository topics

## SYNTAX

### Default (Default)

```
Set-GitHubRepositoryReplaceAllTopics [-Owner] <string> [-Repo] <string> -Names <string[]>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubRepositoryReplaceAllTopics [-Owner] <string> [-Repo] <string> -Body <Object>
 [-Names <string[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetRepositoryReplaceAllTopics

## DESCRIPTION

The Set-GitHubRepositoryReplaceAllTopics cmdlet invokes the PUT method of the /repos/{owner}/{repo}/topics endpoint (Replace all repository topics)

Endpoint: PUT /repos/{owner}/{repo}/topics
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubRepositoryReplaceAllTopics -Owner 'octocat' -Repo 'Hello-World' -Names 'value1', 'value2' -Body @{ key = 'value' }
```

Invokes PUT /repos/{owner}/{repo}/topics

### EXAMPLE 2

```powershell
Set-GitHubRepositoryReplaceAllTopics -Owner 'octocat' -Repo 'Hello-World' -Body @{ names = 'value1', 'value2' }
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

### -Names

An array of topics to add to the repository.
Pass one or more topics to _replace_ the set of existing topics.
Send an empty array ('[]') to clear all topics from the repository.
Note: Topic 'names' will be saved as lowercase.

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

OperationId: repos/replace-all-topics
Category: repos / repos


## RELATED LINKS

- [](https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#replace-all-repository-topics
https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryReplaceAllTopics.html)
- [https://docs.github.com/rest/repos/repos?apiVersion=2026-03-10#replace-all-repository-topics
https://celerium.github.io/Celerium.GitHub/site/Repos/Set-GitHubRepositoryReplaceAllTopics.html]()
{% endraw %}
