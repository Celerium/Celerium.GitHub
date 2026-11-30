---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotCodingAgentPermissionsOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotCodingAgentPermissionsOrganization
---
{% raw %}

# Get-GitHubCopilotCodingAgentPermissionsOrganization

## SYNOPSIS

Get Copilot cloud agent permissions for an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotCodingAgentPermissionsOrganization [-Org] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotCodingAgentPermissionsOrganization

## DESCRIPTION

The Get-GitHubCopilotCodingAgentPermissionsOrganization cmdlet invokes the GET method of the /orgs/{org}/copilot/coding-agent/permissions endpoint (Get Copilot cloud agent permissions for an organization)

[!NOTE]
This endpoint is in public preview and is subject to change.

Gets information about which repositories in an organization have been enabled
or disabled for the Copilot cloud agent.

Organization owners and members with a custom organization role that includes
either the 'View organization Copilot cloud agent settings' or 'Manage organization
Copilot cloud agent settings' permission can use this endpoint to view whether
Copilot cloud agent is enabled for all repositories, selected repositories, or
no repositories owned by the organization.

OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/copilot/coding-agent/permissions
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCopilotCodingAgentPermissionsOrganization -Org 'github'
```

Invokes GET /orgs/{org}/copilot/coding-agent/permissions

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

OperationId: copilot/get-copilot-coding-agent-permissions-organization
Category: copilot / copilot-coding-agent-management


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#get-copilot-cloud-agent-permissions-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotCodingAgentPermissionsOrganization.html)
- [https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#get-copilot-cloud-agent-permissions-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotCodingAgentPermissionsOrganization.html]()
{% endraw %}
