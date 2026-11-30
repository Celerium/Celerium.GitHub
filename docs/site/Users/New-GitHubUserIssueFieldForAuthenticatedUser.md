---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserIssueFieldForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: New-GitHubUserIssueFieldForAuthenticatedUser
---
{% raw %}

# New-GitHubUserIssueFieldForAuthenticatedUser

## SYNOPSIS

Create an issue field

## SYNTAX

### Default (Default)

```
New-GitHubUserIssueFieldForAuthenticatedUser -Name <string> -DataType <string>
 [-Description <string>] [-Visibility <string>] [-BodyOptions <Object[]>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubUserIssueFieldForAuthenticatedUser -Body <Object> [-Name <string>] [-DataType <string>]
 [-Description <string>] [-Visibility <string>] [-BodyOptions <Object[]>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewUserIssueFieldForAuthenticatedUser

## DESCRIPTION

The New-GitHubUserIssueFieldForAuthenticatedUser cmdlet invokes the POST method of the /user/issue-fields endpoint (Create an issue field)

Creates a new issue field for the authenticated user's personal account.

OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

Endpoint: POST /user/issue-fields
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubUserIssueFieldForAuthenticatedUser -Name 'Priority' -DataType 'text' -Body @{ key = 'value' }
```

Invokes POST /user/issue-fields

### EXAMPLE 2

```powershell
New-GitHubUserIssueFieldForAuthenticatedUser -Body @{ name = 'Priority' }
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

### -BodyOptions

Options for select fields.
Required when data_type is 'single_select' or 'multi_select'.

Body property [ options ]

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

The data type of the issue field.

Required unless -Body is used

Body property [ data_type ]

Allowed values:
'text', 'date', 'single_select', 'multi_select', 'number'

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

### -Description

Description of the issue field.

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

### -Name

Name of the issue field.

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

### -Visibility

The visibility of the issue field.
Can be 'restricted' (visible only to the owner and to collaborators on the repository the field is read through) or 'all' (visible to all users who can see issues).
Defaults to 'restricted'.

Allowed values:
'restricted', 'all'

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: users/create-issue-field-for-authenticated-user
Category: users / issue-fields
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#create-an-issue-field
https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserIssueFieldForAuthenticatedUser.html)
- [https://docs.github.com/rest/users/issue-fields?apiVersion=2026-03-10#create-an-issue-field
https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserIssueFieldForAuthenticatedUser.html]()
{% endraw %}
