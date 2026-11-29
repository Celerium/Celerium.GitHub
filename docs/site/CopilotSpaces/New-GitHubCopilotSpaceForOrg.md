---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CopilotSpaces
PlatyPS schema version: 2024-05-01
title: New-GitHubCopilotSpaceForOrg
---
{% raw %}

# New-GitHubCopilotSpaceForOrg

## SYNOPSIS

Create an organization Copilot Space

## SYNTAX

### Default (Default)

```
New-GitHubCopilotSpaceForOrg [-Org] <string> -Name <string> [-Description <string>]
 [-GeneralInstructions <string>] [-BaseRole <string>] [-ResourcesAttributes <Object[]>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
New-GitHubCopilotSpaceForOrg [-Org] <string> -Body <Object> [-Name <string>] [-Description <string>]
 [-GeneralInstructions <string>] [-BaseRole <string>] [-ResourcesAttributes <Object[]>]
 [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewCopilotSpaceForOrg

## DESCRIPTION

The New-GitHubCopilotSpaceForOrg cmdlet invokes the POST method of the /orgs/{org}/copilot-spaces endpoint (Create an organization Copilot Space)

Creates a new Copilot Space owned by an organization.
The authenticated user must have permissions to create spaces in the organization.

Organization members with appropriate permissions can create Copilot Spaces to be shared within their organization.

OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space.
They must also have been granted access to every repository referenced by the submitted resources.

Endpoint: POST /orgs/{org}/copilot-spaces
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubCopilotSpaceForOrg -Org 'github' -Name 'Team Planning Space' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/copilot-spaces

### EXAMPLE 2

```powershell
New-GitHubCopilotSpaceForOrg -Org 'github' -Body @{ name = 'Team Planning Space' }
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

The base role that determines default permissions for organization members.
- 'no_access': No default access (default)
- 'reader': Organization members can read the space
- 'writer': Organization members can read and edit the space
- 'admin': Organization members have full admin access to the space

Body property [ base_role ]

Default value: no_access

Allowed values:
'reader', 'writer', 'admin', 'no_access'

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

### -Org

The organization name.
The name is not case sensitive.

Path parameter [ org ]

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

OperationId: copilot-spaces/create-for-org
Category: copilot-spaces / copilot-spaces


## RELATED LINKS

- [](https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#create-an-organization-copilot-space
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceForOrg.html)
- [https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#create-an-organization-copilot-space
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceForOrg.html]()
{% endraw %}
