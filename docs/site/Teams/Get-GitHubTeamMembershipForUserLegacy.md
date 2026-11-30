---
document type: cmdlet
external help file: Celerium.GitHub-Help.xml
grand_parent: Commands
HelpUri: https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembershipForUserLegacy.html
Locale: en-US
Module Name: Celerium.GitHub
nav_exclude: true
parent: Teams
PlatyPS schema version: 2024-05-01
title: Get-GitHubTeamMembershipForUserLegacy
---
{% raw %}

# Get-GitHubTeamMembershipForUserLegacy

## SYNOPSIS

Get team membership for a user (Legacy)

## SYNTAX

### __AllParameterSets

```
Get-GitHubTeamMembershipForUserLegacy [-TeamId] <long> [-Username] <string> [-Accept <string>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-GHTeamMembershipForUserLegacy

## DESCRIPTION

The Get-GitHubTeamMembershipForUserLegacy cmdlet invokes the GET method of the /teams/{team_id}/memberships/{username} endpoint (Get team membership for a user (Legacy))

[!WARNING]
Endpoint closing down notice: This endpoint route is closing down and will be removed from the Teams API.
We recommend migrating your existing code to use the new Get team membership for a user (https://docs.github.com/rest/teams/members#get-team-membership-for-a-user) endpoint.

Team members will include the members of child teams.

To get a user's membership with a team, the team must be visible to the authenticated user.

Note:
The response contains the 'state' of the membership and the member's 'role'.

The 'role' for organization owners is set to 'maintainer'.
For more information about 'maintainer' roles, see Create a team (https://docs.github.com/rest/teams/teams#create-a-team).

Endpoint: GET /teams/{team_id}/memberships/{username}
API version: 2026-03-10

## EXAMPLES

### EXAMPLE 1

```powershell
Get-GitHubTeamMembershipForUserLegacy -TeamId 1 -Username 'octocat'
```

Invokes GET /teams/{team_id}/memberships/{username}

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

OperationId: teams/get-membership-for-user-legacy
Category: teams / members
Deprecated: this endpoint is deprecated by GitHub


## RELATED LINKS

- [](https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-membership-for-a-user-legacy
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembershipForUserLegacy.html)
- [https://docs.github.com/rest/teams/members?apiVersion=2026-03-10#get-team-membership-for-a-user-legacy
https://celerium.github.io/Celerium.GitHub/site/Teams/Get-GitHubTeamMembershipForUserLegacy.html]()
{% endraw %}
