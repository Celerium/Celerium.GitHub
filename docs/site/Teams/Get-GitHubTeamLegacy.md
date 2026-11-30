---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamLegacy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Get-GitHubTeamLegacy
---
{% raw %}

# Get-GitHubTeamLegacy

## SYNOPSIS

Get a team (Legacy)

## SYNTAX

### __AllParameterSets

```
Get-GitHubTeamLegacy [-TeamId] <long> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHTeamLegacy

## DESCRIPTION

The Get-GitHubTeamLegacy cmdlet invokes the GET method of the /teams/{team_id} endpoint (Get a team (Legacy))

[!WARNING]
Endpoint closing down notice: This endpoint route is closing down and will be removed from the Teams API.
We recommend migrating your existing code to use the Get a team by name (https://docs.github.com/rest/teams/teams#get-a-team-by-name) endpoint.

Endpoint: GET /teams/{team_id}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubTeamLegacy -TeamId 1
```

Invokes GET /teams/{team_id}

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

### -TeamId

The unique identifier of the team.

Path parameter [ team_id ]

```yaml
Type: System.Int64
DefaultValue: 0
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

### System.Int64

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: teams/get-legacy
Category: teams / teams
Deprecated: this endpoint is deprecated by GitHub


## RELATED LINKS

- [](https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#get-a-team-legacy
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamLegacy.html)
- [https://docs.github.com/rest/teams/teams?apiVersion=2026-03-10#get-a-team-legacy
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamLegacy.html]()
{% endraw %}
