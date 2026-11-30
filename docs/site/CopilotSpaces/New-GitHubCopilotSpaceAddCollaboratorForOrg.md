---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceAddCollaboratorForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CopilotSpaces
PlatyPS schema version: 2024-05-01
title: New-GitHubCopilotSpaceAddCollaboratorForOrg
---
{% raw %}

# New-GitHubCopilotSpaceAddCollaboratorForOrg

## SYNOPSIS

Add a collaborator to an organization Copilot Space

## SYNTAX

### Default (Default)

```
New-GitHubCopilotSpaceAddCollaboratorForOrg [-Org] <string> [-SpaceNumber] <long>
 -ActorType <string> -ActorIdentifier <string> -Role <string> [-Accept <string>] [-WhatIf]
 [-Confirm]
```

### Body

```
New-GitHubCopilotSpaceAddCollaboratorForOrg [-Org] <string> [-SpaceNumber] <long> -Body <Object>
 [-ActorType <string>] [-ActorIdentifier <string>] [-Role <string>] [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHNewCopilotSpaceAddCollaboratorForOrg

## DESCRIPTION

The New-GitHubCopilotSpaceAddCollaboratorForOrg cmdlet invokes the POST method of the /orgs/{org}/copilot-spaces/{space_number}/collaborators endpoint (Add a collaborator to an organization Copilot Space)

Adds a collaborator (user or team) to a specific Copilot Space owned by an organization.
The authenticated user must have appropriate permissions to manage collaborators.

Note: When adding users as collaborators, they must already be members of the organization.
When adding teams as collaborators, they must be defined in the organization.

OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space.
They must also have been granted access to every repository referenced by resources in the space.

Endpoint: POST /orgs/{org}/copilot-spaces/{space_number}/collaborators
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
New-GitHubCopilotSpaceAddCollaboratorForOrg -Org 'github' -SpaceNumber 1 -ActorType 'User' -ActorIdentifier 'octocat' -Role 'reader' -Body @{ key = 'value' }
```

Invokes POST /orgs/{org}/copilot-spaces/{space_number}/collaborators

### EXAMPLE 2

```powershell
New-GitHubCopilotSpaceAddCollaboratorForOrg -Org 'github' -SpaceNumber 1 -Body @{ actor_type = 'User' }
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

### -ActorIdentifier

The username (for users) or team slug (for teams).
The numeric ID of a user or team is also accepted.

Required unless -Body is used

Body property [ actor_identifier ]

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

### -ActorType

The type of actor (user or team).

Required unless -Body is used

Body property [ actor_type ]

Allowed values:
'User', 'Team'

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

### -Role

The role to grant to the collaborator.

Required unless -Body is used

Allowed values:
'reader', 'writer', 'admin'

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

### -SpaceNumber

The unique identifier of the Copilot Space.

Path parameter [ space_number ]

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

OperationId: copilot-spaces/add-collaborator-for-org
Category: copilot-spaces / collaborators


## RELATED LINKS

- [](https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#add-a-collaborator-to-an-organization-copilot-space
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceAddCollaboratorForOrg.html)
- [https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#add-a-collaborator-to-an-organization-copilot-space
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/New-GitHubCopilotSpaceAddCollaboratorForOrg.html]()
{% endraw %}
