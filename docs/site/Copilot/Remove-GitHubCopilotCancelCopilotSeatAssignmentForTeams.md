---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams
---
{% raw %}

# Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams

## SYNOPSIS

Remove teams from the Copilot subscription for an organization

## SYNTAX

### Default (Default)

```
Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams [-Org] <string> -SelectedTeams <string[]>
 [-Accept <string>] [-WhatIf] [-Confirm]
```

### Body

```
Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams [-Org] <string> -Body <Object>
 [-SelectedTeams <string[]>] [-Accept <string>] [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveCopilotCancelCopilotSeatAssignmentForTeams

## DESCRIPTION

The Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams cmdlet invokes the DELETE method of the /orgs/{org}/copilot/billing/selected_teams endpoint (Remove teams from the Copilot subscription for an organization)

[!NOTE]
This endpoint is in public preview and is subject to change.

Sets seats for all members of each team specified to "pending cancellation".
This will cause the members of the specified team(s) to lose access to GitHub Copilot at the end of the current billing cycle unless they retain access through another team.
For more information about disabling access to Copilot, see "Revoking access to Copilot for members of your organization (https://docs.github.com/copilot/managing-copilot/managing-github-copilot-in-your-organization/managing-access-to-github-copilot-in-your-organization/revoking-access-to-copilot-for-members-of-your-organization)."

Only organization owners can cancel Copilot seats for their organization members.

The response contains the total number of seats set to "pending cancellation".

OAuth app tokens and personal access tokens (classic) need either the 'manage_billing:copilot' or 'admin:org' scopes to use this endpoint.

Endpoint: DELETE /orgs/{org}/copilot/billing/selected_teams
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams -Org 'github' -SelectedTeams 'value1', 'value2' -Body @{ key = 'value' }
```

Invokes DELETE /orgs/{org}/copilot/billing/selected_teams

### EXAMPLE 2

```powershell
Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams -Org 'github' -Body @{ selected_teams = 'value1', 'value2' }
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

### -SelectedTeams

The names of teams from which to revoke access to GitHub Copilot.

Required unless -Body is used

Body property [ selected_teams ]

```yaml
Type: System.String[]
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

OperationId: copilot/cancel-copilot-seat-assignment-for-teams
Category: copilot / copilot-user-management


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#remove-teams-from-the-copilot-subscription-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams.html)
- [https://docs.github.com/rest/copilot/copilot-user-management?apiVersion=2026-03-10#remove-teams-from-the-copilot-subscription-for-an-organization
https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotCancelCopilotSeatAssignmentForTeams.html]()
{% endraw %}
