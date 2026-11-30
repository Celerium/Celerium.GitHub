---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization
---
{% raw %}

# Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization

## SYNOPSIS

Disable a repository for Copilot cloud agent in an organization

## SYNTAX

### __AllParameterSets

```
Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization [-Org] <string>
 [-RepositoryId] <long> [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveCopilotDisableCopilotCodingAgentForRepositoryInOrganization

## DESCRIPTION

The Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization cmdlet invokes the DELETE method of the /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id} endpoint (Disable a repository for Copilot cloud agent in an organization)

[!NOTE]
This endpoint is in public preview and is subject to change.

Removes a repository from the list of selected repositories enabled for Copilot
cloud agent in an organization.
This method can only be called when the
cloud agent repository policy is set to 'selected'.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scopes to use this endpoint.

Endpoint: DELETE /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization -Org 'github' -RepositoryId 1
```

Invokes DELETE /orgs/{org}/copilot/coding-agent/permissions/repositories/{repository_id}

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

### -RepositoryId

The unique identifier of the repository.

Path parameter [ repository_id ]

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

OperationId: copilot/disable-copilot-coding-agent-for-repository-in-organization
Category: copilot / copilot-coding-agent-management


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#disable-a-repository-for-copilot-cloud-agent-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization.html)
- [https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#disable-a-repository-for-copilot-cloud-agent-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotDisableCopilotCodingAgentForRepositoryInOrganization.html]()
{% endraw %}
