---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization
---
{% raw %}

# Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization

## SYNOPSIS

List repositories enabled for Copilot cloud agent in an organization

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization [-Org] <string> [-PerPage <long>]
 [-Page <long>] [-AllResults] [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotCodingAgentSelectedRepositoriesForOrganization

## DESCRIPTION

The Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization cmdlet invokes the GET method of the /orgs/{org}/copilot/coding-agent/permissions/repositories endpoint (List repositories enabled for Copilot cloud agent in an organization)

[!NOTE]
This endpoint is in public preview and is subject to change.

Lists the selected repositories that are enabled for Copilot cloud agent in an organization.

Organization owners and members with a custom organization role that includes
either the 'View organization Copilot cloud agent settings' or 'Manage organization
Copilot cloud agent settings' permission can use this endpoint when the coding agent
repository policy is set to 'selected' to see which repositories have been enabled.

OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

Endpoint: GET /orgs/{org}/copilot/coding-agent/permissions/repositories
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization -Org 'github'
```

Invokes GET /orgs/{org}/copilot/coding-agent/permissions/repositories

### EXAMPLE 2

```powershell
Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization -Org 'github' -AllResults
```

Returns the items of every page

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

### -AllResults

Follows the pagination links & returns the items of every page.
100 items are requested per page unless the per page parameter is used

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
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

### -Page

The page number of the results to fetch.
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ page ]

Default value: 1

```yaml
Type: System.Int64
DefaultValue: 0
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

### -PerPage

The number of results per page (max 100).
For more information, see "Using pagination in the REST API (https://docs.github.com/rest/using-the-rest-api/using-pagination-in-the-rest-api)."

Query parameter [ per_page ]

Default value: 30

```yaml
Type: System.Int64
DefaultValue: 0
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

OperationId: copilot/list-copilot-coding-agent-selected-repositories-for-organization
Category: copilot / copilot-coding-agent-management


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#list-repositories-enabled-for-copilot-cloud-agent-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization.html)
- [https://docs.github.com/rest/copilot/copilot-coding-agent-management?apiVersion=2026-03-10#list-repositories-enabled-for-copilot-cloud-agent-in-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Get-GitHubCopilotCodingAgentSelectedRepositoriesForOrganization.html]()
{% endraw %}
