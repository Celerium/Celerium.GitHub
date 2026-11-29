---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserIssueTypeForAuthenticatedUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Users
PlatyPS schema version: 2024-05-01
title: New-GitHubUserIssueTypeForAuthenticatedUser
---
{% raw %}

# New-GitHubUserIssueTypeForAuthenticatedUser

## SYNOPSIS

Create an issue type

## SYNTAX

### Default (Default)

```
New-GitHubUserIssueTypeForAuthenticatedUser -Name <string> -IsEnabled [-Description <string>]
 [-Color <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubUserIssueTypeForAuthenticatedUser -Body <Object> [-Name <string>] [-IsEnabled]
 [-Description <string>] [-Color <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewUserIssueTypeForAuthenticatedUser

## DESCRIPTION

The New-GitHubUserIssueTypeForAuthenticatedUser cmdlet invokes the POST method of the /user/issue-types endpoint (Create an issue type)

Creates a new issue type for the authenticated user's personal account.

OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

Endpoint: POST /user/issue-types
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubUserIssueTypeForAuthenticatedUser -Name 'Epic' -IsEnabled -Body @{ key = 'value' }
```

Invokes POST /user/issue-types

### EXAMPLE 2

```powershell
New-GitHubUserIssueTypeForAuthenticatedUser -Body @{ name = 'Epic' }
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

### -Color

Color for the issue type.

Allowed values:
'gray', 'blue', 'green', 'yellow', 'orange', 'red', 'pink', 'purple'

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

### -Description

Description of the issue type.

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

### -IsEnabled

Whether or not the issue type is enabled.

Required unless -Body is used

Body property [ is_enabled ]

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -Name

Name of the issue type.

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

OperationId: users/create-issue-type-for-authenticated-user
Category: users / issue-types
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#create-an-issue-type
https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserIssueTypeForAuthenticatedUser.html)
- [https://docs.github.com/rest/users/issue-types?apiVersion=2026-03-10#create-an-issue-type
https://celerium.github.io/Celerium.GitHub/site/Users/New-GitHubUserIssueTypeForAuthenticatedUser.html]()
{% endraw %}
