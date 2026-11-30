---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Set-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization
---
{% raw %}

# Set-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization

## SYNOPSIS

Set selected repositories for Copilot cloud agent in an organization

## SYNTAX

### Default (Default)

```
Set-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization [-Org] <string>
 -SelectedRepositoryIds <long[]> [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization [-Org] <string> -Body <Object>
 [-SelectedRepositoryIds <long[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCopilotCodingAgentSelectedRepositoriesForOrganization

## DESCRIPTION

The Set-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization cmdlet invokes the PUT method of the /orgs/{org}/copilot/coding-agent/permissions/repositories endpoint (Set selected repositories for Copilot cloud agent in an organization)

[!NOTE]
This endpoint is in public preview and is subject to change.

Replaces the list of selected repositories that are enabled for Copilot cloud
agent in an organization.
This method can only be called when the cloud agent
repository policy is set to 'selected'.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: PUT /orgs/{org}/copilot/coding-agent/permissions/repositories
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Set-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization -Org 'github' -SelectedRepositoryIds 1, 2 -Body @{ key = 'value' }
```

Invokes PUT /orgs/{org}/copilot/coding-agent/permissions/repositories

### EXAMPLE 2

```powershell
Set-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization -Org 'github' -Body @{ selected_repository_ids = 1, 2 }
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

### -SelectedRepositoryIds

List of repository IDs to enable for Copilot cloud agent.

Required unless -Body is used

Body property [ selected_repository_ids ]

```yaml
Type: System.Int64[]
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: copilot/set-copilot-coding-agent-selected-repositories-for-organization
Category: copilot / copilot-coding-agent-management


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-selected-repositories-for-copilot-cloud-agent-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization.html)
- [https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-selected-repositories-for-copilot-cloud-agent-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization.html]()
{% endraw %}
