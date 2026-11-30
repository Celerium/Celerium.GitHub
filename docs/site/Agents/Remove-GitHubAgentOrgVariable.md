---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Agents/Remove-GitHubAgentOrgVariable.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Agents
PlatyPS schema version: 2024-05-01
title: Remove-GitHubAgentOrgVariable
---
{% raw %}

# Remove-GitHubAgentOrgVariable

## SYNOPSIS

Delete an organization variable

## SYNTAX

### __AllParameterSets

```
Remove-GitHubAgentOrgVariable [-Org] <string> [-Name] <string> [-Accept <string>] [-WhatIf]
 [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveAgentOrgVariable

## DESCRIPTION

The Remove-GitHubAgentOrgVariable cmdlet invokes the DELETE method of the /orgs/{org}/agents/variables/{name} endpoint (Delete an organization variable)

Deletes an organization agent variable using the variable name.

Authenticated users must have collaborator access to a repository to create, update, or read variables.

OAuth tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.
If the repository is private, OAuth tokens and personal access tokens (classic) need the 'repo' scope to use this endpoint.

Endpoint: DELETE /orgs/{org}/agents/variables/{name}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
'
```

Invokes DELETE /orgs/{org}/agents/variables/{name}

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

### -Name

The name of the variable.

Path parameter [ name ]

```yaml
Type: System.String
DefaultValue: ''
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

OperationId: agents/delete-org-variable
Category: agents / variables


## RELATED LINKS

- [](https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#delete-an-organization-variable
https://celerium.github.io/Celerium.GitHub/site/Agents/Remove-GitHubAgentOrgVariable.html)
- [https://docs.github.com/rest/agents/variables?apiVersion=2026-03-10#delete-an-organization-variable
https://celerium.github.io/Celerium.GitHub/site/Agents/Remove-GitHubAgentOrgVariable.html]()
{% endraw %}
