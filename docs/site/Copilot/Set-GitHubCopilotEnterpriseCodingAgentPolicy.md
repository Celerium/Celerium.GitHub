---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotEnterpriseCodingAgentPolicy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Set-GitHubCopilotEnterpriseCodingAgentPolicy
---
{% raw %}

# Set-GitHubCopilotEnterpriseCodingAgentPolicy

## SYNOPSIS

Set the coding agent policy for an enterprise

## SYNTAX

### Default (Default)

```
Set-GitHubCopilotEnterpriseCodingAgentPolicy [-Enterprise] <string> -PolicyState <string>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Set-GitHubCopilotEnterpriseCodingAgentPolicy [-Enterprise] <string> -Body <Object>
 [-PolicyState <string>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHSetCopilotEnterpriseCodingAgentPolicy

## DESCRIPTION

The Set-GitHubCopilotEnterpriseCodingAgentPolicy cmdlet invokes the PUT method of the /enterprises/{enterprise}/copilot/policies/coding_agent endpoint (Set the coding agent policy for an enterprise)

Sets the policy for Copilot cloud agent usage across an enterprise.

Enterprise owners can configure whether Copilot cloud agent is enabled for all
organizations, disabled for all organizations, configured by individual organization
admins, or enabled for selected organizations only.

Only enterprise owners can set the coding agent policy for their enterprise.

OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'admin:enterprise' scopes to use this endpoint.

Endpoint: PUT /enterprises/{enterprise}/copilot/policies/coding_agent
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
' -PolicyState 'enabled_for_all_orgs' -Body @{ key = 'value' }
```

Invokes PUT /enterprises/{enterprise}/copilot/policies/coding_agent

### EXAMPLE 2

```powershell
' -Body @{ policy_state = 'enabled_for_all_orgs' }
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
The coding agent policy configuration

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

### -Enterprise

The slug version of the enterprise name.

Path parameter [ enterprise ]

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

### -PolicyState

The policy state for Copilot cloud agent in the enterprise.
Can be one of 'enabled_for_all_orgs', 'disabled_for_all_orgs', 'enabled_for_selected_orgs', or 'configured_by_org_admins'.

Required unless -Body is used

Body property [ policy_state ]

Allowed values:
'enabled_for_all_orgs', 'disabled_for_all_orgs', 'enabled_for_selected_orgs', 'configured_by_org_admins'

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

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: copilot/set-enterprise-coding-agent-policy
Category: copilot / copilot-coding-agent-management
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-the-coding-agent-policy-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotEnterpriseCodingAgentPolicy.html)
- [https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#set-the-coding-agent-policy-for-an-enterprise
https://celerium.github.io/Celerium.GitHub/site/Copilot/Set-GitHubCopilotEnterpriseCodingAgentPolicy.html]()
{% endraw %}
