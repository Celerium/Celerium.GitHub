---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CopilotSpaces
PlatyPS schema version: 2024-05-01
title: New-GitHubCopilotSpaceForUser
---
{% raw %}

# New-GitHubCopilotSpaceForUser

## SYNOPSIS

Create a Copilot Space for a user

## SYNTAX

### Default (Default)

```
New-GitHubCopilotSpaceForUser [-Username] <string> -Name <string> [-Description <string>]
 [-GeneralInstructions <string>] [-BaseRole <string>] [-ResourcesAttributes <Object[]>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubCopilotSpaceForUser [-Username] <string> -Body <Object> [-Name <string>]
 [-Description <string>] [-GeneralInstructions <string>] [-BaseRole <string>]
 [-ResourcesAttributes <Object[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewCopilotSpaceForUser

## DESCRIPTION

The New-GitHubCopilotSpaceForUser cmdlet invokes the POST method of the /users/{username}/copilot-spaces endpoint (Create a Copilot Space for a user)

Creates a new Copilot Space owned by a user.
Only the authenticated user can create spaces for their own account.

Users can create personal Copilot Spaces for their individual use.

OAuth app tokens and personal access tokens (classic) need the 'read:user' scope to use this endpoint.

Endpoint: POST /users/{username}/copilot-spaces
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubCopilotSpaceForUser -Username 'octocat' -Name 'My Development Space' -Body @{ key = 'value' }
```

Invokes POST /users/{username}/copilot-spaces

### EXAMPLE 2

```powershell
New-GitHubCopilotSpaceForUser -Username 'octocat' -Body @{ name = 'My Development Space' }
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

### -BaseRole

The base role that determines default permissions for the space.
- 'no_access': No default access (default)
- 'reader': Makes the space publicly readable
Note: User spaces do not support writer or admin base roles.

Body property [ base_role ]

Default value: no_access

Allowed values:
'reader', 'no_access'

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

### -Description

A description of the Copilot Space.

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

### -GeneralInstructions

General instructions for the Copilot Space.

Body property [ general_instructions ]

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

The name of the Copilot Space.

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

### -ResourcesAttributes

Resources to attach to the space.

Body property [ resources_attributes ]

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

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: copilot-spaces/create-for-user
Category: copilot-spaces / copilot-spaces
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#create-a-copilot-space-for-a-user
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceForUser.html)
- [https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#create-a-copilot-space-for-a-user
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceForUser.html]()
{% endraw %}
