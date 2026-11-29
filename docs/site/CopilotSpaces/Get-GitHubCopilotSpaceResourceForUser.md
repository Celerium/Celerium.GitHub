---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceResourceForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CopilotSpaces
PlatyPS schema version: 2024-05-01
title: Get-GitHubCopilotSpaceResourceForUser
---
{% raw %}

# Get-GitHubCopilotSpaceResourceForUser

## SYNOPSIS

Get a resource for a Copilot Space for a user

## SYNTAX

### __AllParameterSets

```
Get-GitHubCopilotSpaceResourceForUser [-Username] <string> [-SpaceNumber] <long>
 [-SpaceResourceId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHCopilotSpaceResourceForUser

## DESCRIPTION

The Get-GitHubCopilotSpaceResourceForUser cmdlet invokes the GET method of the /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id} endpoint (Get a resource for a Copilot Space for a user)

Gets a specific resource attached to a Copilot Space owned by a user.
The authenticated user must have appropriate permissions to view the space.

OAuth app tokens and personal access tokens (classic) need the 'read:user' scope to use this endpoint.

Endpoint: GET /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubCopilotSpaceResourceForUser -Username 'octocat' -SpaceNumber 1 -SpaceResourceId 1
```

Invokes GET /users/{username}/copilot-spaces/{space_number}/resources/{space_resource_id}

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

### -Username

The handle for the GitHub user account.

Path parameter [ username ]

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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: copilot-spaces/get-resource-for-user
Category: copilot-spaces / resources
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#get-a-resource-for-a-copilot-space-for-a-user
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceResourceForUser.html)
- [https://docs.github.com/rest/copilot-spaces/resources?apiVersion=2026-03-10#get-a-resource-for-a-copilot-space-for-a-user
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Get-GitHubCopilotSpaceResourceForUser.html]()
{% endraw %}
