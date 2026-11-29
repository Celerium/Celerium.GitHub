---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectDraftItemForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Projects
PlatyPS schema version: 2024-05-01
title: New-GitHubProjectDraftItemForAuthenticatedUser
---
{% raw %}

# New-GitHubProjectDraftItemForAuthenticatedUser

## SYNOPSIS

Create draft item for user owned project

## SYNTAX

### Default (Default)

```
New-GitHubProjectDraftItemForAuthenticatedUser [-UserId] <string> [-ProjectNumber] <long>
 -Title <string> [-BodyText <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubProjectDraftItemForAuthenticatedUser [-UserId] <string> [-ProjectNumber] <long>
 -Body <Object> [-Title <string>] [-BodyText <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewProjectDraftItemForAuthenticatedUser

## DESCRIPTION

The New-GitHubProjectDraftItemForAuthenticatedUser cmdlet invokes the POST method of the /user/{user_id}/projectsV2/{project_number}/drafts endpoint (Create draft item for user owned project)

Create draft issue item for the specified user owned project.

Endpoint: POST /user/{user_id}/projectsV2/{project_number}/drafts
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -ProjectNumber 1 -Title 'Sample Draft Issue Title' -Body @{ key = 'value' }
```

Invokes POST /user/{user_id}/projectsV2/{project_number}/drafts

### EXAMPLE 2

```powershell
' -ProjectNumber 1 -Body @{ title = 'Sample Draft Issue Title' }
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
Details of the draft item to create in the project.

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

### -BodyText

The body content of the draft issue item to create in the project.

Body property [ body ]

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

### -Title

The title of the draft issue item to create in the project.

Required unless -Body is used

```yaml
Type: System.String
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

### -UserId

The unique identifier of the user.

Path parameter [ user_id ]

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

OperationId: projects/create-draft-item-for-authenticated-user
Category: projects / drafts


## RELATED LINKS

- [](https://docs.github.com/rest/projects/drafts?apiVersion=2026-03-10#create-draft-item-for-user-owned-project
https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectDraftItemForAuthenticatedUser.html)
- [https://docs.github.com/rest/projects/drafts?apiVersion=2026-03-10#create-draft-item-for-user-owned-project
https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectDraftItemForAuthenticatedUser.html]()
{% endraw %}
