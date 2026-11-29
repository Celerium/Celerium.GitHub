---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Remove-GitHubCopilotSpaceForUser.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: CopilotSpaces
PlatyPS schema version: 2024-05-01
title: Remove-GitHubCopilotSpaceForUser
---
{% raw %}

# Remove-GitHubCopilotSpaceForUser

## SYNOPSIS

Delete a Copilot Space for a user

## SYNTAX

### __AllParameterSets

```
Remove-GitHubCopilotSpaceForUser [-Username] <string> [-SpaceNumber] <long> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveCopilotSpaceForUser

## DESCRIPTION

The Remove-GitHubCopilotSpaceForUser cmdlet invokes the DELETE method of the /users/{username}/copilot-spaces/{space_number} endpoint (Delete a Copilot Space for a user)

Deletes a Copilot Space owned by a user.
The authenticated user must be the owner of the space.

Warning: This action is permanent and cannot be undone.
Deleting a space will remove all associated resources and configurations.

OAuth app tokens and personal access tokens (classic) need the 'user' scope to use this endpoint.

Endpoint: DELETE /users/{username}/copilot-spaces/{space_number}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubCopilotSpaceForUser -Username 'octocat' -SpaceNumber 1
```

Invokes DELETE /users/{username}/copilot-spaces/{space_number}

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

OperationId: copilot-spaces/delete-for-user
Category: copilot-spaces / copilot-spaces
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#delete-a-copilot-space-for-a-user
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Remove-GitHubCopilotSpaceForUser.html)
- [https://docs.github.com/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10#delete-a-copilot-space-for-a-user
https://celerium.github.io/Celerium.GitHub/site/CopilotSpaces/Remove-GitHubCopilotSpaceForUser.html]()
{% endraw %}
