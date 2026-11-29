---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMemberLegacy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Get-GitHubTeamMemberLegacy
---
{% raw %}

# Get-GitHubTeamMemberLegacy

## SYNOPSIS

Get team member (Legacy)

## SYNTAX

### __AllParameterSets

```
Get-GitHubTeamMemberLegacy [-TeamId] <long> [-Username] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHTeamMemberLegacy

## DESCRIPTION

The Get-GitHubTeamMemberLegacy cmdlet invokes the GET method of the /teams/{team_id}/members/{username} endpoint (Get team member (Legacy))

The "Get team member" endpoint (described below) is closing down.

We recommend using the Get team membership for a user (https://docs.github.com/rest/teams/members#get-team-membership-for-a-user) endpoint instead.
It allows you to get both active and pending memberships.

To list members in a team, the team must be visible to the authenticated user.

Endpoint: GET /teams/{team_id}/members/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubTeamMemberLegacy -TeamId 1 -Username 'octocat'
```

Invokes GET /teams/{team_id}/members/{username}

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

### System.Int64

{{ Fill in the Description }}

### System.String

{{ Fill in the Description }}

## OUTPUTS

### The response of the GitHub API (objects

{{ Fill in the Description }}

## NOTES

OperationId: teams/get-member-legacy
Category: teams / members
Deprecated: this endpoint is deprecated by GitHub
Boolean endpoint: returns $true for a 204 response & $false for a 404 response


## RELATED LINKS

- [](https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-member-legacy
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMemberLegacy.html)
- [https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-member-legacy
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMemberLegacy.html]()
{% endraw %}
