---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectAddFieldForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Projects
PlatyPS schema version: 2024-05-01
title: New-GitHubProjectAddFieldForUser
---
{% raw %}

# New-GitHubProjectAddFieldForUser

## SYNOPSIS

Add field to user owned project

## SYNTAX

### Default (Default)

```
New-GitHubProjectAddFieldForUser [-Username] <string> [-ProjectNumber] <long> -Name <string>
 -DataType <string> [-SingleSelectOptions <Object[]>] [-IterationConfiguration <Object>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubProjectAddFieldForUser [-Username] <string> [-ProjectNumber] <long> -Body <Object>
 [-Name <string>] [-DataType <string>] [-SingleSelectOptions <Object[]>]
 [-IterationConfiguration <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewProjectAddFieldForUser

## DESCRIPTION

The New-GitHubProjectAddFieldForUser cmdlet invokes the POST method of the /users/{username}/projectsV2/{project_number}/fields endpoint (Add field to user owned project)

Add a field to a specified user owned project.

Endpoint: POST /users/{username}/projectsV2/{project_number}/fields
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubProjectAddFieldForUser -Username 'octocat' -ProjectNumber 1 -Name 'Team notes' -DataType 'text' -Body @{ key = 'value' }
```

Invokes POST /users/{username}/projectsV2/{project_number}/fields

### EXAMPLE 2

```powershell
New-GitHubProjectAddFieldForUser -Username 'octocat' -ProjectNumber 1 -Body @{ name = 'Team notes' }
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

### -DataType

The field's data type.

Required unless -Body is used

Body property [ data_type ]

Allowed values:
'text', 'number', 'date'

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

### -IterationConfiguration

The configuration for iteration fields.

Body property [ iteration_configuration ]

```yaml
Type: System.Object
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

### -Name

The name of the field.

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

### -SingleSelectOptions

The options available for single select fields.
At least one option must be provided when creating a single select field.

Body property [ single_select_options ]

```yaml
Type: System.Object[]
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

OperationId: projects/add-field-for-user
Category: projects / fields


## RELATED LINKS

- [](https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#add-field-to-user-owned-project
https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectAddFieldForUser.html)
- [https://docs.github.com/rest/projects/fields?apiVersion=2026-03-10#add-field-to-user-owned-project
https://celerium.github.io/Celerium.GitHub/site/Projects/New-GitHubProjectAddFieldForUser.html]()
{% endraw %}
