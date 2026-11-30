---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Projects/Set-GitHubProjectItemForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Projects
PlatyPS schema version: 2024-05-01
title: Set-GitHubProjectItemForUser
---
{% raw %}

# Set-GitHubProjectItemForUser

## SYNOPSIS

Update project item for user

## SYNTAX

### Default (Default)

```
Set-GitHubProjectItemForUser [-Username] <string> [-ProjectNumber] <long> [-ItemId] <long>
 -Fields <Object[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubProjectItemForUser [-Username] <string> [-ProjectNumber] <long> [-ItemId] <long>
 -Body <Object> [-Fields <Object[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetProjectItemForUser

## DESCRIPTION

The Set-GitHubProjectItemForUser cmdlet invokes the PATCH method of the /users/{username}/projectsV2/{project_number}/items/{item_id} endpoint (Update project item for user)

Update a specific item in a user-owned project.

Endpoint: PATCH /users/{username}/projectsV2/{project_number}/items/{item_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubProjectItemForUser -Username 'octocat' -ProjectNumber 1 -ItemId 1 -Fields @(@{ key = 'value' }) -Body @{ key = 'value' }
```

Invokes PATCH /users/{username}/projectsV2/{project_number}/items/{item_id}

### EXAMPLE 2

```powershell
Set-GitHubProjectItemForUser -Username 'octocat' -ProjectNumber 1 -ItemId 1 -Body @{ fields = @(@{ key = 'value' }) }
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
Field updates to apply to the project item.
Only text, number, date, single select, and iteration fields are supported.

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

### -Fields

A list of field updates to apply.

Required unless -Body is used

```yaml
Type: System.Object[]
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

### -ItemId

The unique identifier of the project item.

Path parameter [ item_id ]

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ProjectNumber

The project's number.

Path parameter [ project_number ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### -Username

The handle for the GitHub user account.

Path parameter [ username ]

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: projects/update-item-for-user
Category: projects / items


## RELATED LINKS

- [](https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#update-project-item-for-user
https://celerium.github.io/Celerium.GitHub/site/Projects/Set-GitHubProjectItemForUser.html)
- [https://docs.github.com/rest/projects/items?apiVersion=2026-03-10#update-project-item-for-user
https://celerium.github.io/Celerium.GitHub/site/Projects/Set-GitHubProjectItemForUser.html]()
{% endraw %}
