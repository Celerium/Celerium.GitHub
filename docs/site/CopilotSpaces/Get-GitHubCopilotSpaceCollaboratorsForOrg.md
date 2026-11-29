---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceCollaboratorsForOrg.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CopilotSpaces
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotSpaceCollaboratorsForOrg
---
{% raw %}

# Get-GitHubCopilotSpaceCollaboratorsForOrg

## SYNOPSIS

List collaborators for an organization Copilot Space

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotSpaceCollaboratorsForOrg [-Org] <string> [-SpaceNumber] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotSpaceCollaboratorsForOrg

## DESCRIPTION

The Get-GitHubCopilotSpaceCollaboratorsForOrg cmdlet invokes the GET method of the /orgs/{org}/copilot-spaces/{space_number}/collaborators endpoint (List collaborators for an organization Copilot Space)

Lists all collaborators for a specific Copilot Space owned by an organization.
The authenticated user must have appropriate permissions to view collaborators.

Each collaborator entry specifies which user or team has access to the space and at what level (reader, writer, or admin).
The space owner (organization) is excluded from this list.

Note: Team collaborators listed here are teams that are defined in the organization.

OAuth app tokens and personal access tokens (classic) need the 'read:org' scope to use this endpoint.

Fine-grained tokens and GitHub App user access tokens must have been granted access to the organization that owns the space.
They must also have been granted access to every repository referenced by resources in the space.

Endpoint: GET /orgs/{org}/copilot-spaces/{space_number}/collaborators
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCopilotSpaceCollaboratorsForOrg -Org 'github' -SpaceNumber 1
```

Invokes GET /orgs/{org}/copilot-spaces/{space_number}/collaborators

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

OperationId: copilot-spaces/list-collaborators-for-org
Category: copilot-spaces / collaborators


## RELATED LINKS

- [](https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#list-collaborators-for-an-organization-copilot-space
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceCollaboratorsForOrg.html)
- [https://docs.github.com/rest/copilot-spaces/collaborators?apiVersion=2026-03-10#list-collaborators-for-an-organization-copilot-space
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceCollaboratorsForOrg.html]()
{% endraw %}
