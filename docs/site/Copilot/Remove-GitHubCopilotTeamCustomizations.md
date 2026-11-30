---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotTeamCustomizations.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Copilot
PlatyPS schema version: 2024-05-01
title: Remove-GitHubCopilotTeamCustomizations
---
{% raw %}

# Remove-GitHubCopilotTeamCustomizations

## SYNOPSIS

Delete Copilot customizations for a team

## SYNTAX

### __AllParameterSets

```
Remove-GitHubCopilotTeamCustomizations [-Org] <string> [-TeamSlug] <string> [-Accept <string>]
 [-WhatIf] [-Confirm]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHRemoveCopilotTeamCustomizations

## DESCRIPTION

The Remove-GitHubCopilotTeamCustomizations cmdlet invokes the DELETE method of the /orgs/{org}/teams/{team_slug}/copilot/customizations endpoint (Delete Copilot customizations for a team)

[!NOTE]
This endpoint is in public preview and is subject to change.

Deletes the GitHub-managed Copilot customizations of a team.
Deleting customizations that don't exist succeeds.

The authenticated user must be an organization owner or a team maintainer.
Teams that keep their
customizations in a repository return '409'.

OAuth app tokens and personal access tokens (classic) need the 'admin:org' scope to use this endpoint.

Endpoint: DELETE /orgs/{org}/teams/{team_slug}/copilot/customizations
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-GitHubCopilotTeamCustomizations -Org 'github' -TeamSlug 'justice-league'
```

Invokes DELETE /orgs/{org}/teams/{team_slug}/copilot/customizations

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

### -TeamSlug

The slug of the team name.

Path parameter [ team_slug ]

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

OperationId: copilot/delete-copilot-team-customizations
Category: copilot / copilot-team-customizations
Not enabled for GitHub Apps


## RELATED LINKS

- [](https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#delete-copilot-customizations-for-a-team
https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotTeamCustomizations.html)
- [https://docs.github.com/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10#delete-copilot-customizations-for-a-team
https://celerium.github.io/Celerium.GitHub/site/Copilot/Remove-GitHubCopilotTeamCustomizations.html]()
{% endraw %}
