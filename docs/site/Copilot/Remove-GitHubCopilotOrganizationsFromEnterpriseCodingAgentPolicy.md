---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotOrganizationsFromEnterpriseCodingAgentPolicy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Remove-GitHubCopilotOrganizationsFromEnterpriseCodingAgentPolicy
---
{% raw %}

# Remove-GitHubCopilotOrganizationsFromEnterpriseCodingAgentPolicy

## SYNOPSIS

Remove organizations from the enterprise coding agent policy

## SYNTAX

### __AllParameterSets

```
Remove-GitHubCopilotOrganizationsFromEnterpriseCodingAgentPolicy [-Enterprise] <string>
 [-Organizations <string[]>] [-CustomProperties <Object[]>] [-Body <Object>] [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveCopilotOrganizationsFromEnterpriseCodingAgentPolicy

## DESCRIPTION

The Remove-GitHubCopilotOrganizationsFromEnterpriseCodingAgentPolicy cmdlet invokes the DELETE method of the /enterprises/{enterprise}/copilot/policies/coding_agent/organizations endpoint (Remove organizations from the enterprise coding agent policy)

Disables Copilot cloud agent for the specified organizations within the enterprise.

The enterprise's coding agent policy must be set to 'enabled_for_selected_orgs' before
using this endpoint.
Organizations can be specified by login or matched via custom properties.

Only organizations that have Copilot enabled and belong to the enterprise will be affected.

Only enterprise owners can remove organizations from the coding agent policy.

OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'admin:enterprise' scopes to use this endpoint.

Endpoint: DELETE /enterprises/{enterprise}/copilot/policies/coding_agent/organizations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes DELETE /enterprises/{enterprise}/copilot/policies/coding_agent/organizations

### EXAMPLE 2

```powershell
' -Body @{ organizations = 'value1', 'value2' }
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
The organizations to disable Copilot cloud agent for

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

### -CustomProperties

List of custom property filters to match organizations.
Organizations matching any of the specified property name/value pairs will be included.
This is a one-time operation, setting the property on an organization in the future will not automatically update its coding agent policy.

Body property [ custom_properties ]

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

### -Organizations

List of organization logins within the enterprise to disable Copilot cloud agent for.

```yaml
Type: System.String[]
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

OperationId: copilot/remove-organizations-from-enterprise-coding-agent-policy
Category: copilot / copilot-coding-agent-management
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#remove-organizations-from-the-enterprise-coding-agent-policy
https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotOrganizationsFromEnterpriseCodingAgentPolicy.html)
- [https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#remove-organizations-from-the-enterprise-coding-agent-policy
https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotOrganizationsFromEnterpriseCodingAgentPolicy.html]()
{% endraw %}
