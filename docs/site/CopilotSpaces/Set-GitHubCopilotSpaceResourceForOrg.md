---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Set-GitHubCopilotSpaceResourceForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CopilotSpaces
PlatyPS schema version: 2024-05-01
title: Set-GitHubCopilotSpaceResourceForOrg
---
{% raw %}

# Set-GitHubCopilotSpaceResourceForOrg

## SYNOPSIS

Set a resource for an organization Copilot Space

## SYNTAX

### __AllParameterSets

```
Set-GitHubCopilotSpaceResourceForOrg [-Org] <string> [-SpaceNumber] <long> [-SpaceResourceId] <long>
 [-Metadata <Object>] [-Body <Object>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCopilotSpaceResourceForOrg

## DESCRIPTION

The Set-GitHubCopilotSpaceResourceForOrg cmdlet invokes the PUT method of the /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id} endpoint (Set a resource for an organization Copilot Space)

Updates the metadata of a resource in a specific Copilot Space owned by an organization.
The authenticated user must have write permissions on the space.

OAuth app tokens and personal access tokens (classic) need the 'write:org' scope to use this endpoint.

Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space.
They must also have been granted access to every repository referenced by resources in the space, including the resource being updated.

Endpoint: PUT /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubCopilotSpaceResourceForOrg -Org 'github' -SpaceNumber 1 -SpaceResourceId 1
```

Invokes PUT /orgs/{org}/copilot-spaces/{space_number}/resources/{space_resource_id}

### EXAMPLE 2

```powershell
Set-GitHubCopilotSpaceResourceForOrg -Org 'github' -SpaceNumber 1 -SpaceResourceId 1 -Body @{ metadata = @{ key = 'value' } }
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

### -Metadata

Updated resource-specific metadata.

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

### -SpaceResourceId

The unique identifier of the resource.

Path parameter [ space_resource_id ]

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

OperationId: copilot-spaces/update-resource-for-org
Category: copilot-spaces / resources


## RELATED LINKS

- [](https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#set-a-resource-for-an-organization-copilot-space
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Set-GitHubCopilotSpaceResourceForOrg.html)
- [https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#set-a-resource-for-an-organization-copilot-space
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Set-GitHubCopilotSpaceResourceForOrg.html]()
{% endraw %}
